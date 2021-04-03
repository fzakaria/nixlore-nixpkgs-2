From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: devendor libbpf
Date: Sat, 03 Apr 2021 01:23:03 +0000
Message-ID: <118121.c812772341@nixpkgs.nixlore.dev>
In-Reply-To: <118121@nixpkgs.nixlore.dev>
References: <118121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118121#issuecomment-812772341
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's possible I've misunderstood something but I'm not inclined to accept this patch. It simply removes support for many kernels and users, and has little upside. When it still builds where it shouldn't, it's discovered this is only the case due to some spooky action-at-a-distance interaction between the include priorities of glibc, the linux kernel, and libbpf, and all of them duplicating things, apparently? This is all just too fragile to rely on I'm afraid, unless we have a solid grasp of what is supposed to be happening.

If it builds for all kernels it doesn't remove support for anything, and it doesn't look fragile -- 
in this case the only confusion was in my head when I did the original post.
I thought bcc was kernel dependent because kernel headers ultimately come from the kernel, but in nixos cases kernel headers are packaged in glibc's output directory (hence me saying it comes with glibc, it's not actually duplicated in glibc sources) and the only reason bcc is a kernel package is they need to know the module path... Which is actually a bad thing because that means you can't use a bcc for a different kernel if you upgrade your system without rebooting :|

I think bcc should be moved out of kernelPackages and just use `/run/booted-system/kernel-modules/lib/modules/` for cmake's `-DBCC_KERNEL_MODULES_DIR` like systemd does... Anyway that's out of scope of this PR and I won't put my hands into that.


So basically even bcc in linuxPackages_4_14 use linux 5.11 kernel headers, and things just work™ because the kernel doesn't break its API:
```
$ nix-shell -A linuxPackages_5_4.bcc
...
$ rm -rf /tmp/bcc && mkdir /tmp/bcc && cd /tmp/bcc && unpackPhase && cd source
$ cmakeConfigurePhase && cd build && make VERBOSE=1
...
$ cd /tmp/bcc/source/build/introspection && /nix/store/gdg97kdw8k7nqg704g4gm3cn8280bmgr-gcc-wrapper-10.2.0/bin/gcc  -I/nix/store/cval94fchij6pmjszffcyciq26xmd638-llvm-7.1.0/include/../tools/clang/include -I/tmp/bcc/source/src/cc -I/tmp/bcc/source/src/cc/api -I/tmp/bcc/source/src/cc/libbpf/include/uapi -Wall -O3 -DNDEBUG -E /tmp/bcc/source/introspection/bps.c | grep bpf.h
...
/nix/store/hnpwygsgcwxq15za8kgc3qvnh9rpwzp0-glibc-2.32-39-dev/include/linux/bpf.h
...
$ nix-store --query -R /nix/store/hnpwygsgcwxq15za8kgc3qvnh9rpwzp0-glibc-2.32-39-dev | grep linux-header
/nix/store/vrnaqvg51zwh8y2b4y6cbj0didk467gp-linux-headers-5.11
```

So basically the only change wrt headers this bring is that we need linux-headers to be roughly at least as up to date as the version vendored in libbpf source tree; given how up to date we are I don't see that as much of a problem for master but it can be more annoying for stable branches perhaps if you ever update bcc/bpf there?

The second "challenge" this change brings is that bcc now no longer picks the "correct" version of libbpf, so if the API changes builds can also stop working. I don't expect libbpf upgrades to break bcc too often but bcc updates will most likely often need libbpf upgrade as new functions are added for new types  (e.g. kernel added support for btf floats so libbpf gained `btf__add_float` and if bcc starts using it it'll need a new libbpf upgrade) -- but that's how all dependencies work, and other distros have the same requirements (and e.g. debian is a first class citizen for bcc), they will probably make sure this is workable.


Anyway shrug I only did that after being told off for just noting pahole vendors libbpf where pahole doesn't yet have a built-in way of building with distro's version, and pointed out there are other software like bcc that have a proper way of doing it and still vendor it... If y'all want to fight over it have fun.

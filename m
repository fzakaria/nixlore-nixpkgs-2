From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Thu, 17 Dec 2020 22:19:29 +0000
Message-ID: <106988.c747736096@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-747736096
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcnmx I can't say anything about whether ``qemu`` SHOULD have dynamic libraries or not, but it certainly seems to.

After adding ``autoPatchelfHook``, attempting build (note: the downstream failure of ``libguestfs`` relies on ``qemu-kvm``, hence this particular path):
```
$ /nix/store/bvcs7mq94cscy9y5fgcnz2nc5qdczqyx-qemu-5.2.0/bin/qemu-kvm
/nix/store/bvcs7mq94cscy9y5fgcnz2nc5qdczqyx-qemu-5.2.0/bin/qemu-system-x86_64: error while loading shared libraries: libpixman-1.so.0: cannot open shared object file: No such file or directory
$ /nix/store/bvcs7mq94cscy9y5fgcnz2nc5qdczqyx-qemu-5.2.0/bin/.qemu-system-x86_64-wrapped 
/nix/store/bvcs7mq94cscy9y5fgcnz2nc5qdczqyx-qemu-5.2.0/bin/.qemu-system-x86_64-wrapped: error while loading shared libraries: libpixman-1.so.0: cannot open shared object file: No such file or directory
$ ldd /nix/store/bvcs7mq94cscy9y5fgcnz2nc5qdczqyx-qemu-5.2.0/bin/.qemu-system-x86_64-wrapped | grep pixman
        libpixman-1.so.0 => /lib/x86_64-linux-gnu/libpixman-1.so.0 (0x00007fa65853a000)
```
It seems that this dynamic library isn't being patched like the rest. I checked the derivation's ``buildInputs``, and there's DEFINITELY ``libpixman``, which hints that this is again an ``autoPatchelfHook`` error, so waiting on #106830...
Pushing this latest fixup.

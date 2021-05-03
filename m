From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: build PVH variant of Grub2 for Xen
Date: Mon, 03 May 2021 17:19:21 +0000
Message-ID: <121514.c831405973@nixpkgs.nixlore.dev>
In-Reply-To: <121514@nixpkgs.nixlore.dev>
References: <121514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121514#issuecomment-831405973
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr I'm not sure if it's possible to exclude arm64 from the build of the package? `xen_pvh` is not available for `aarch64`, and I think it's the same for regular `xen` as well (which looks like my PR):

```
$ ./configure --with-platform=xen --target=aarch64
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... aarch64-unknown-none
checking for a BSD-compatible install... /nix/store/dyikz835agazxvxm9fj7xqlsz0k34iwj-coreutils-8.32/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/dyikz835agazxvxm9fj7xqlsz0k34iwj-coreutils-8.32/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking pkg-config is at least version 0.9.0... yes
configure: error: platform "xen" is not supported for target CPU "arm64"
```

Any pointers on how I should solve the build error? Or do I need to?

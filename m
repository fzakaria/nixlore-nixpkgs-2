From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem5: init at v22.1
Date: Fri, 22 Dec 2023 10:09:28 +0000
Message-ID: <240446.c1867495649@nixpkgs.nixlore.dev>
In-Reply-To: <240446@nixpkgs.nixlore.dev>
References: <240446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240446#issuecomment-1867495649
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think building m5 should also be added to the script since it is an essential part of the gem5.
```scons build/x86/out/m5```
Currently specifying this via buildInputs creates linking errors
```bash
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: cannot find -lm: No such file or directory
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: cannot find -lc: No such file or directory
collect2: error: ld returned 1 exit status
```
I can solve these by specifying `pkgs.glibc.static` and `pkgs.zlib.static` however this time it breaks gem5 build.
I am not sure whether it is safe to use gem5 with dynamic glibc and m5 with static glibc together.

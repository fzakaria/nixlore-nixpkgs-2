From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator may cause crashes
Date: Wed, 21 Oct 2020 22:11:30 +0000
Message-ID: <100799.c713906202@nixpkgs.nixlore.dev>
In-Reply-To: <100799@nixpkgs.nixlore.dev>
References: <100799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100799#issuecomment-713906202
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue I believe, see #93116. For now the easiest work around is when you run into it is `mv /etc/ld-nix.so.preload /etc/ld-nix.so.preload.tmp`. I am not sure if it is an issue with preloading in `environment.memoryAllocator` being done badly. Firefox will segfault and so will Chromium when used with any memory allocator other than what they bundle. (Unless you select build flags which disable their memory allocators they use.) I think dynamic loading is naturally fragile and you should expect weird things.

As for why `nix-shell --pure` is affected, doing `nix-shell --pure -p hello --run 'env | grep glibc'` shows it loads glibc which has the patch that looks for `/etc/ld-nix.so.preload` even in `nix-shell --pure`.

https://github.com/NixOS/nixpkgs/blob/b3aed163d551a7c8829132022531f7526fa8a2ac/pkgs/development/libraries/glibc/common.nix#L69

One could possible expand the patch to check `IN_NIX_SHELL` and if it is set to `pure` do not load `/etc/ld-nix.so.preload`.

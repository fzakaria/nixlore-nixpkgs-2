From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bsdiff: security and bug fixes
Date: Mon, 15 Nov 2021 11:19:27 +0000
Message-ID: <145955.rc749229601@nixpkgs.nixlore.dev>
In-Reply-To: <145955.rc749220576@nixpkgs.nixlore.dev>
References: <145955@nixpkgs.nixlore.dev> <145955.rc749220576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145955#discussion_r749229601
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bsdiff/default.nix b/pkgs/tools/compression/bsdiff/default.nix
> @@ -10,7 +10,26 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/b/bsdiff/4.3-22/debian/patches/31-bug-632585-mmap-dst-file-instead-of-malloc-read-it.patch";
> +      sha256 = "sha256-Of4aOcI0rsgdRzPqyw2VRn2p9wQuo3hdlgDTBdXGzoc=";
> +    })
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/b/bsdiff/4.3-22/debian/patches/32-bug-632585-use-int32_t-instead-off_t-for-file-size.patch";
> +      sha256 = "sha256-SooFnFK4uKNXvXQb/LEcH8GocnRtkryExI4b3BZTsAY=";
> +    })

Mostly cosmetic, but maybe it would be better to organize the patches between:

- Needed for it to compile (e.g.: `./include-systypes.patch`)
- Security
- Optimizations

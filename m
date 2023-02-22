From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 22 Feb 2023 07:39:21 +0000
Message-ID: <217585.rc1113938519@nixpkgs.nixlore.dev>
In-Reply-To: <217585.r1308661773@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.r1308661773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1113938519
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2021_8.nix b/pkgs/development/libraries/tbb/2021_8.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  patches = [
> +    # Fix musl build; vendored from https://github.com/oneapi-src/oneTBB/pull/899
> +    ./musl.patch

I suggest using `fetchpatch` here against https://github.com/oneapi-src/oneTBB/commit/493774eb57f9c424fc8907d137665e687861ad94.patch URL. It should be more clear it's not a `nixpkgs`-specific patch.

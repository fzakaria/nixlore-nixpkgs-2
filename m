From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 21 Nov 2022 20:47:13 +0000
Message-ID: <195606.rc1028501101@nixpkgs.nixlore.dev>
In-Reply-To: <195606.rc1027369293@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.rc1027369293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1028501101
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -98,21 +100,37 @@ let
> [...]
>          (fetchpatch {
>            url = "https://github.com/crystal-lang/crystal/pull/11399.patch";
>            sha256 = "sha256-CjNpkQQ2UREADmlyLUt7zbhjXf0rTjFhNbFYLwJKkc8=";
>          })
> +      ] ++ lib.optionals (lib.versionAtLeast version "1.3.0" && lib.versionOlder version "1.6.0") [
> +        # needed for #12601 to get applied successfully
> +        (fetchpatch {
> +          url = "https://github.com/crystal-lang/crystal/commit/bf4009dacbf67a63a1cbaffddbdc99549bb70a03.patch";

Both should be done now:
- release mode only for the compiler: https://github.com/NixOS/nixpkgs/pull/195606/commits/5564346d68f6696e18dab41cf3546325e7b4647a
- disable ffi for < 1.6.1: https://github.com/NixOS/nixpkgs/pull/195606/commits/b1be734009b3b9aa217d8561846fce9c9beafb37

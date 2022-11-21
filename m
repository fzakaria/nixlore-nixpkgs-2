From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 21 Nov 2022 02:25:32 +0000
Message-ID: <195606.rc1027456522@nixpkgs.nixlore.dev>
In-Reply-To: <195606.rc1027369293@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.rc1027369293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1027456522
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

Couldn't apply https://github.com/crystal-lang/crystal/pull/12601 without it on < 1.6.0 (due to the `ffi_spec.cr` changes) - if there's a better alternative I'll gladly change it to that!

From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] textual-paint: init at 0.1.0
Date: Thu, 17 Aug 2023 03:08:19 +0000
Message-ID: <249623.rc1296624564@nixpkgs.nixlore.dev>
In-Reply-To: <249623.patch.7cd096dbc5a5@nixpkgs.nixlore.dev>
References: <249623@nixpkgs.nixlore.dev> <249623.patch.7cd096dbc5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249623#discussion_r1296624564
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/textual-paint/default.nix b/pkgs/applications/graphics/textual-paint/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, fetchpatch
> +}:
> +
> +let
> +  python = python3.override {
> +    packageOverrides = _: super: {
> +      pillow = super.pillow.overridePythonAttrs rec {
> +        version = "9.5.0";

There are other applications that call for older `pillow` versions. For example, I [proposed adding a patch](https://github.com/NixOS/nixpkgs/pull/247618/files#diff-abf89f4398bd57d38105975edb6f1aaf6671b588eadedb84f6dd7b4f59a4bfb2) to another application to point it at `10.0.0`. Would it be better to add a `pillow_950` to `python3Packages`?

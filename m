From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: fix cross
Date: Wed, 31 Aug 2022 20:01:51 +0000
Message-ID: <189130.rc959977685@nixpkgs.nixlore.dev>
In-Reply-To: <189130.patch.cf360a109584@nixpkgs.nixlore.dev>
References: <189130@nixpkgs.nixlore.dev> <189130.patch.cf360a109584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189130#discussion_r959977685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -29,8 +29,24 @@ stdenv.mkDerivation {
> [...]
> +    (fetchpatch {
> +      name = "compile-sane-desc-for-build.patch";
> +      url = "https://raw.githubusercontent.com/void-linux/void-packages/4b97cd2fb4ec38712544438c2491b6d7d5ab334a/srcpkgs/sane/patches/sane-desc-cross.patch";
> +      sha256 = "sha256-QTHTzmEpoO69dWRJtYsX5WR877TWYuVTSX3ZSoHYp54=";
> +      postFetch = ''
> +        substituteInPlace $out \
> +          --replace 'cc -I' '$(CC_FOR_BUILD) -I'
> +      '';

IIRC changing this will change the hash, so we should do it in postPatch instead to be safe.

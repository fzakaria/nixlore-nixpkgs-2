From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: add patch for CVE-2021-32613
Date: Mon, 31 May 2021 13:56:16 +0000
Message-ID: <125066.rc642508197@nixpkgs.nixlore.dev>
In-Reply-To: <125066.patch.16ce96934052@nixpkgs.nixlore.dev>
References: <125066@nixpkgs.nixlore.dev> <125066.patch.16ce96934052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125066#discussion_r642508197
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
> @@ -37,6 +38,19 @@ stdenv.mkDerivation rec {
> [...]
> +    # fix for CVE-2021-32613
> +    (fetchpatch {
> +      url = "https://github.com/radareorg/radare2/commit/5e16e2d1c9fe245e4c17005d779fde91ec0b9c05.patch";
> +      sha256 = "sha256-zCFNn968buLuSqfUT5E+72qz0l1tA3fEUQIxJl2nd3I=";
> +    })
> +    (fetchpatch {
> +      name = "CVE-2021-32613.patch";
> +      url = "https://github.com/radareorg/radare2/commit/049de62730f4954ef9a642f2eeebbca30a8eccdc.patch";

I wonder if rizzin is also affected.

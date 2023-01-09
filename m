From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_acpica-tools:_20220331_=E2=86=92_20221020?=
Date: Mon, 09 Jan 2023 02:17:09 +0000
Message-ID: <209739.rc1064246250@nixpkgs.nixlore.dev>
In-Reply-To: <209739.rc1064217166@nixpkgs.nixlore.dev>
References: <209739@nixpkgs.nixlore.dev> <209739.rc1064217166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209739#discussion_r1064246250
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
> @@ -27,7 +29,10 @@ stdenv.mkDerivation rec {
>      "iasl"
>    ];
>  
> -  NIX_CFLAGS_COMPILE = "-O3";
> +  NIX_CFLAGS_COMPILE = [
> +    "-Wno-dangling-pointer"

Apologies, extracting some version bumps from https://github.com/NixOS/nixpkgs/pull/206907 and forgot to remove gcc12 specific changes.

Removed that flag addition from this merge request.

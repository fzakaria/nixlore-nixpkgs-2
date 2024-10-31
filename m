From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for plugins on darwin
Date: Thu, 31 Oct 2024 11:28:16 +0000
Message-ID: <242562.rc1824296391@nixpkgs.nixlore.dev>
In-Reply-To: <242562.rc1261104361@nixpkgs.nixlore.dev>
References: <242562@nixpkgs.nixlore.dev> <242562.rc1261104361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242562#discussion_r1824296391
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/darwin.nix b/pkgs/applications/editors/jetbrains/darwin.nix
> @@ -19,8 +19,9 @@ let
>    loname = lib.toLower productShort;
>  in
>  stdenvNoCC.mkDerivation {
> -  inherit pname meta src version plugins;
> +  inherit pname src version plugins product;

It is referenced in `rootDir = if stdenv.hostPlatform.isDarwin then "Applications/${ide.product}.app/Contents" else meta.mainProgram;`. I put it in `passthru` for now but I'm not sure if it works.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 11 Oct 2020 07:48:46 +0000
Message-ID: <100066.rc502879871@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc502831436@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc502831436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502879871
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -1,52 +1,165 @@
> [...]
>    wxPython = python.pkgs.wxPython_4_0;
>  
>  in
>  stdenv.mkDerivation rec {
>  
> -  passthru.libraries = callPackages ./libraries.nix versionConfig.libVersion;
> +  passthru.libraries = callPackages ./libraries.nix { inherit libSrc libVersion; };
> +  passthru.i18n = callPackage ./i18n.nix {

We are already doing some backwards incompatible changes. Hence I'd keep things as are :). Sorry for maybe misleading you. I'm thinking as I'm reviewing.

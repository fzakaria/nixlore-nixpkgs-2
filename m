From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 21:09:23 +0000
Message-ID: <100066.rc502832546@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc502831436@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc502831436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502832546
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

OTH, I agree that putting `i18n` outside of libraries makes more sense, since it's a requirement of `base.nix` and not the rest, so... maybe make `passthru.libraries.i18n = throw "this attribute has moved to "kicad-unstable.passthru.i18n"`. Or maybe use `lib.warn`.

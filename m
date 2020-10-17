From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hime: fix enable hime, remove hime-all package
Date: Sat, 17 Oct 2020 00:08:22 +0000
Message-ID: <100213.rc506768466@nixpkgs.nixlore.dev>
In-Reply-To: <100213.patch.52b903b3c4bb@nixpkgs.nixlore.dev>
References: <100213@nixpkgs.nixlore.dev> <100213.patch.52b903b3c4bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100213#discussion_r506768466
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/hime/default.nix b/pkgs/tools/inputmethods/hime/default.nix
> @@ -16,25 +17,18 @@ stdenv.mkDerivation {
> [...]
> -  patchPhase = ''
> -    patchShebangs configure
> -  '';
> +  buildInputs = [ libXtst gtk2 gtk3 qt4 qt5.qtbase ];
>  
> -  # The configure script already auto-detect libchewing and anthy,
> -  # so we do not need additional flags for libchewing or anthy
> +  patchPhase = "patchShebangs configure";

we usually don't override patchPhase, because it might collide with the `patches` attribute
```suggestion
  preConfigure = "patchShebangs configure";
```
besides that, LGTM

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mindforger: remove use of deprecated QtWebKit
Date: Mon, 10 May 2021 22:38:22 +0000
Message-ID: <122476.rc629727228@nixpkgs.nixlore.dev>
In-Reply-To: <122476.patch.48f22f432d5c@nixpkgs.nixlore.dev>
References: <122476@nixpkgs.nixlore.dev> <122476.patch.48f22f432d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122476#discussion_r629727228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -18,18 +18,18 @@ mkDerivation rec {
> [...]
>  
>    postPatch = ''
>      substituteInPlace lib/src/install/installer.cpp --replace /usr "$out"
>      substituteInPlace app/resources/gnome-shell/mindforger.desktop --replace /usr "$out"
>    '';
>  
> -  qmakeFlags = [ "-r mindforger.pro" "CONFIG+=mfnoccache" ] ;
> +  qmakeFlags = [ "-r mindforger.pro" "CONFIG+=mfnoccache" "CONFIG+=mfwebengine"] ;

```suggestion
  qmakeFlags = [
    "-r"
    "mindforger.pro"
    "CONFIG+=mfnoccache"
    "CONFIG+=mfwebengine"
  ];
```

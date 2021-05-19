From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-qt: 1.1.4 -> 1.3.0
Date: Wed, 19 May 2021 10:39:57 +0000
Message-ID: <123629.rc635119012@nixpkgs.nixlore.dev>
In-Reply-To: <123629.patch.dce2a7a763dc@nixpkgs.nixlore.dev>
References: <123629@nixpkgs.nixlore.dev> <123629.patch.dce2a7a763dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123629#discussion_r635119012
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adwaita-qt/default.nix b/pkgs/data/themes/adwaita-qt/default.nix
> @@ -18,11 +28,13 @@ mkDerivation rec {
>  
>    buildInputs = [
>      qtbase
> +    qt5.qtx11extras
> +    xorg.libxcb

Instead, you would use a conditional here:

```suggestion
  ] ++ lib.optionals stdenv.isLinux [
    xorg.libxcb
```

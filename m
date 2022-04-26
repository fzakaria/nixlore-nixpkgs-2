From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Tue, 26 Apr 2022 15:32:43 +0000
Message-ID: <169600.rc858865712@nixpkgs.nixlore.dev>
In-Reply-To: <169600.rc858108074@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev> <169600.rc858108074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#discussion_r858865712
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kaddressbook.nix b/pkgs/applications/kde/kaddressbook.nix
> @@ -21,4 +21,7 @@ mkDerivation {
>      kdbusaddons ki18n kontactinterface kparts kpimtextedit
>      kxmlgui libkdepim libkleo mailcommon pimcommon prison qgpgme qtbase
>    ];
> +  postInstall = ''
> +    mkdir -p "$out/include/KF5"
> +  '';

Describing better for batch commit:
```suggestion
  postInstall = ''
    # added as an include directory by cmake files and fails to compile if it's missing
    mkdir -p "$out/include/KF5"
  '';
```

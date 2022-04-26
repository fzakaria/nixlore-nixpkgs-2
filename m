From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Tue, 26 Apr 2022 14:47:07 +0000
Message-ID: <169600.rc858808108@nixpkgs.nixlore.dev>
In-Reply-To: <169600.rc858108074@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev> <169600.rc858108074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#discussion_r858808108
X-GitHub-Login: SuperSandro2000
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

```suggestion
  postInstall = ''
    # added as an include directory by other packages which fail to compile if the it is missing
    mkdir -p "$out/include/KF5"
  '';
```
or something like this

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kde: link frameworkintegration to kpackage
Date: Sat, 03 Apr 2021 22:30:19 +0000
Message-ID: <118438.rc606717925@nixpkgs.nixlore.dev>
In-Reply-To: <118438.patch.9764c25a91c5@nixpkgs.nixlore.dev>
References: <118438@nixpkgs.nixlore.dev> <118438.patch.9764c25a91c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118438#discussion_r606717925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix b/pkgs/development/libraries/kde-frameworks/frameworkintegration.nix
> @@ -14,4 +15,7 @@ mkDerivation {
>      kwidgetsaddons libXcursor qtx11extras
>    ];
>    propagatedBuildInputs = [ kconfigwidgets kiconthemes ];
> +  postInstall=''
> +    ln -s {${kpackage},$out}/libexec

```suggestion
    ln -s ${kpackage/libexec $out/libexec
```

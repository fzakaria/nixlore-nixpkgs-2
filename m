From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Wed, 08 Nov 2023 05:17:32 +0000
Message-ID: <251671.rc1385996159@nixpkgs.nixlore.dev>
In-Reply-To: <251671.patch.4bd758c9634e@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev> <251671.patch.4bd758c9634e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#discussion_r1385996159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35044,7 +35044,11 @@ with pkgs;
> [...]
>  
>    qutebrowser = callPackage ../applications/networking/browsers/qutebrowser {
> -    inherit (qt6Packages) qtbase qtwebengine wrapQtAppsHook qtwayland;
> +    inherit (__splicedPackages.qt6Packages) qtbase qtwebengine wrapQtAppsHook qtwayland;
> +  };
> +
> +  qutebrowser-qt5 = callPackage ../applications/networking/browsers/qutebrowser {
> +    inherit (__splicedPackages.libsForQt5) qtbase qtwebengine wrapQtAppsHook qtwayland;

```suggestion
    inherit (if stdenv.buildPlatform == stdenv.hostPlatform then __splicedPackages.qt6Packages else __splicedPackages.libsForQt5)
      qtbase qtwebengine wrapQtAppsHook qtwayland;
  };
```

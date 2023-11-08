From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Wed, 08 Nov 2023 05:41:22 +0000
Message-ID: <251671.rc1386021174@nixpkgs.nixlore.dev>
In-Reply-To: <251671.rc1385996159@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev> <251671.rc1385996159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#discussion_r1386021174
X-GitHub-Login: dotlambda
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

I don't think we should make it intransparent to the user that they're using a different Qt version when cross-compiling.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Wed, 08 Nov 2023 05:39:56 +0000
Message-ID: <251671.rc1386020141@nixpkgs.nixlore.dev>
In-Reply-To: <251671.rc1385990065@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev> <251671.rc1385990065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#discussion_r1386020141
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35044,7 +35044,11 @@ with pkgs;
>    };
>  
>    qutebrowser = callPackage ../applications/networking/browsers/qutebrowser {
> -    inherit (qt6Packages) qtbase qtwebengine wrapQtAppsHook qtwayland;
> +    inherit (__splicedPackages.qt6Packages) qtbase qtwebengine wrapQtAppsHook qtwayland;
> +  };
> +
> +  qutebrowser-qt5 = callPackage ../applications/networking/browsers/qutebrowser {

I honestly don't care, `nix-env` shouldn't be used. This might be fixed by marking the Qt 5 version insecure though.

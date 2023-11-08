From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Wed, 08 Nov 2023 05:12:46 +0000
Message-ID: <251671.rc1385990065@nixpkgs.nixlore.dev>
In-Reply-To: <251671.patch.4bd758c9634e@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev> <251671.patch.4bd758c9634e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#discussion_r1385990065
X-GitHub-Login: Artturin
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

It needs to have -qt5 appended to the `pname` https://github.com/NixOS/nixpkgs/blob/40e5c0270fab19a0201e9a03791112b90fe09ed9/pkgs/applications/networking/browsers/qutebrowser/default.nix#L29

Because nix-env uses `name` , idk what it does when 2 derivations have the same pname and version

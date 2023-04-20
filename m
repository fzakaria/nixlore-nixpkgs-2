From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: build with Qt6
Date: Thu, 20 Apr 2023 17:30:43 +0000
Message-ID: <227301.rc1172900216@nixpkgs.nixlore.dev>
In-Reply-To: <227301.patch.57de621aaef7@nixpkgs.nixlore.dev>
References: <227301@nixpkgs.nixlore.dev> <227301.patch.57de621aaef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227301#discussion_r1172900216
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11522,9 +11522,13 @@ with pkgs;
> [...]
> -  qownnotes = darwin.apple_sdk_11_0.callPackage ../applications/office/qownnotes {
> +  qownnotes-qt5 = if stdenv.isDarwin then darwin.apple_sdk_11_0.callPackage ../applications/office/qownnotes {
>      inherit (libsForQt5) qmake qtbase qtdeclarative qtsvg qttools qtwayland qtwebsockets qtx11extras qtxmlpatterns wrapQtAppsHook;
> -  };
> +  } else libsForQt5.callPackage ../applications/office/qownnotes { };
> +  qownnotes-qt6 = if stdenv.isDarwin then darwin.apple_sdk_11_0.callPackage ../applications/office/qownnotes {
> +    inherit (qt6Packages) qmake qtbase qtdeclarative qtsvg qttools qtwayland qtwebsockets qt5compat wrapQtAppsHook;
> +  } else qt6Packages.callPackage ../applications/office/qownnotes { };

```suggestion
  qownnotes-qt6 = qt6Packages.callPackage ../applications/office/qownnotes {
    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
  };
```

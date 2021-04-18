From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine, webkitgtk: try harder to avoid timeouts
Date: Sun, 18 Apr 2021 12:06:43 +0000
Message-ID: <119777.rc615389661@nixpkgs.nixlore.dev>
In-Reply-To: <119777.patch.b0dae10ba7b8@nixpkgs.nixlore.dev>
References: <119777@nixpkgs.nixlore.dev> <119777.patch.b0dae10ba7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119777#discussion_r615389661
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -236,12 +236,14 @@ qtModule {
>      sed 's/${lib.head (lib.splitString "-" version)} /${qtCompatVersion} /' -i "$out"/lib/cmake/*/*Config.cmake
>    '';
>  
> +  requiredSystemFeatures = [ "big-parallel" ];

For my own education, what does this do?

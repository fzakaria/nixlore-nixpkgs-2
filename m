From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine, webkitgtk: try harder to avoid timeouts
Date: Sun, 18 Apr 2021 14:26:56 +0000
Message-ID: <119777.rc615406433@nixpkgs.nixlore.dev>
In-Reply-To: <119777.rc615389661@nixpkgs.nixlore.dev>
References: <119777@nixpkgs.nixlore.dev> <119777.rc615389661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119777#discussion_r615406433
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -236,12 +236,14 @@ qtModule {
>      sed 's/${lib.head (lib.splitString "-" version)} /${qtCompatVersion} /' -i "$out"/lib/cmake/*/*Config.cmake
>    '';
>  
> +  requiredSystemFeatures = [ "big-parallel" ];

On Nix level `requiredSystemFeatures` restricts doing the build on machines that are tagged by the same string (more in [Nix manual](https://nixos.org/manual/nix/stable/)).  [Apparently](https://github.com/NixOS/nixpkgs/pull/86063#issuecomment-620156069) `"big-parallel"` also get some special treatment when scheduled on Hydra.nixos.org.

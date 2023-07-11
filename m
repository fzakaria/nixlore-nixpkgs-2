From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{mainline,early-access}: unnest callPacakge
Date: Tue, 11 Jul 2023 13:06:26 +0000
Message-ID: <242682.rc1259709328@nixpkgs.nixlore.dev>
In-Reply-To: <242682.patch.fb6c984d942b@nixpkgs.nixlore.dev>
References: <242682@nixpkgs.nixlore.dev> <242682.patch.fb6c984d942b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242682#discussion_r1259709328
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2633,11 +2633,13 @@ with pkgs;
>  
>    ### APPLICATIONS/EMULATORS/YUZU
>  
> -  yuzu-mainline = qt6Packages.callPackage ../applications/emulators/yuzu {
> +  yuzu-mainline = import ../applications/emulators/yuzu {
> +    inherit (pkgs) qt6Packages fetchFromGitHub fetchgit fetchurl fetchzip runCommand gnutar;

This `pkgs` here seems unnecessary.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpmmanager: fix build, switch to Qt5
Date: Fri, 13 May 2022 14:45:04 +0000
Message-ID: <172833.rc872480048@nixpkgs.nixlore.dev>
In-Reply-To: <172833.patch.4a18eff46c59@nixpkgs.nixlore.dev>
References: <172833@nixpkgs.nixlore.dev> <172833.patch.4a18eff46c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172833#discussion_r872480048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tpmmanager/default.nix b/pkgs/applications/misc/tpmmanager/default.nix
> @@ -8,12 +8,20 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "sha256-UZYn4ssbvLpdB0DssT7MXqQZCu1KkLf/Bsb45Rvgm+E=";
>    };
>  
> -  nativeBuildInputs = [ qmake4Hook ];
> +  patches = [
> +    (fetchpatch {
> +      # build with Qt5
> +      url = "https://patch-diff.githubusercontent.com/raw/Rohde-Schwarz/TPMManager/pull/6.patch";

Please fetch https://github.com/Rohde-Schwarz/TPMManager/commit/f62c0f2de2097af9b504c80d6193818e6e4ca84f.patch and https://github.com/Rohde-Schwarz/TPMManager/commit/c287a841ac6b057ed35799949211866b9f533561.patch instead.

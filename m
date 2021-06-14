From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Mon, 14 Jun 2021 17:52:21 +0000
Message-ID: <96325.rc651156232@nixpkgs.nixlore.dev>
In-Reply-To: <96325.patch.3669c3315b87@nixpkgs.nixlore.dev>
References: <96325@nixpkgs.nixlore.dev> <96325.patch.3669c3315b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96325#discussion_r651156232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/phodav/default.nix b/pkgs/tools/networking/phodav/default.nix
> @@ -21,7 +21,13 @@ in stdenv.mkDerivation rec {
> [...]
> -  outputs = [ "out" "dev" "lib" ];
> +  outputs = [ "out" "dev" "lib" "udev" ];
> +
> +  # We need to do this pre-configure otherwise the data/ folder disappears.
> +  preConfigurePhases = ["udevInstallPhase"];
> +  udevInstallPhase = ''
> +    install -vDt $udev/lib/udev/rules.d/ data/*-spice-webdavd.rules
> +  '';

I don't think we need an extra output for this tiny file. Just put it into $out.

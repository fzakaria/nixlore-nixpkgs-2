From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Tue, 28 Jun 2022 15:36:56 +0000
Message-ID: <147786.rc908634667@nixpkgs.nixlore.dev>
In-Reply-To: <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev> <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#discussion_r908634667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/asusctl/default.nix b/pkgs/tools/misc/asusctl/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  buildInputs = [ udev ];
> +
> +  cargoHash = "sha256-bFfO6UAje+Wmcfi85IGgzK0GmE16dJxb8xDlcFHrX+M=";
> +
> +  # Use default phases since the build scripts install systemd services, udev rules, ... too
> +  makeFlags = [ "prefix=${placeholder "out"}" "configdir=${placeholder "out"}/etc" ];
> +  buildPhase = "buildPhase";
> +  installPhase = "installPhase";

This also needs a proper solution.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rancid: init at 3.13
Date: Fri, 17 Nov 2023 11:46:10 +0000
Message-ID: <196722.rc1397152574@nixpkgs.nixlore.dev>
In-Reply-To: <196722.patch.bcd030f086bd@nixpkgs.nixlore.dev>
References: <196722@nixpkgs.nixlore.dev> <196722.patch.bcd030f086bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196722#discussion_r1397152574
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rancid/package.nix b/pkgs/by-name/ra/rancid/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +}:
> +
> +# we cannot use resholvePackage yet - the scripts are too hairy
> +
> +let
> +  inherit (lib) concatStringsSep makeBinPath mapAttrsToList replaceStrings;
> +
> +  # The installer executes ping to figure out how to call it and then sets the

If this `ping` script is meant for the installer, how come we can't be sure whether `/run/wrappers/bin/ping` exists or not? That test in the script is a bit confusing... Reading the script it feels as if it is meant to be a `ping` wrapper that the binaries produced by the derivation need to use as a `ping` executable, but this first line seems to tell otherwise.

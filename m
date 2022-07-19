From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui-beta: 8.8.0-165.BETA -> 8.8.0-215.BETA
Date: Tue, 19 Jul 2022 23:12:22 +0000
Message-ID: <181004.rc925029593@nixpkgs.nixlore.dev>
In-Reply-To: <181004.rc918407019@nixpkgs.nixlore.dev>
References: <181004@nixpkgs.nixlore.dev> <181004.rc918407019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181004#discussion_r925029593
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/beta.nix b/pkgs/applications/misc/1password-gui/beta.nix
> @@ -44,12 +44,19 @@ let
> [...]
> -  };
> +  src =
> +    if stdenv.hostPlatform.system == "aarch64-linux" then
> +      fetchurl {
> +        url = "https://downloads.1password.com/linux/tar/beta/aarch64/1password-${version}.arm64.tar.gz";
> +        sha256 = "sha256-LqZAewI6dU9lalVL6A/oPUopS8HZ09SZpRrurVq2wKI=";
> +      }
> +    else

I don't think making this very Linux specific derivation mac compatible would be in scope for a version bump.

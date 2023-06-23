From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonEmulatorHook: fix canExecute safety assertion
Date: Fri, 23 Jun 2023 08:52:35 +0000
Message-ID: <238654.rc1239552561@nixpkgs.nixlore.dev>
In-Reply-To: <238654.patch.e31d94126fa6@nixpkgs.nixlore.dev>
References: <238654@nixpkgs.nixlore.dev> <238654.patch.e31d94126fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238654#discussion_r1239552561
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5542,18 +5542,23 @@ with pkgs;
> [...]
> -          };
> -        } ../development/tools/build-managers/meson/emulator-hook.sh
> -    else throw "mesonEmulatorHook has to be in a conditional to check if the target binaries can be executed i.e. (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)";
> +        };
> +      }
> +      # The throw is moved into the `makeSetupHook` derivation, so that its
> +      # outer level, but not its outPath can still be evaluated if the condition
> +      # doesn't hold. This ensures that splicing still can work correctly.

Cute.

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonEmulatorHook: fix canExecute safety assertion
Date: Tue, 08 Aug 2023 10:09:08 +0000
Message-ID: <238654.rc1286905416@nixpkgs.nixlore.dev>
In-Reply-To: <238654.rc1239559837@nixpkgs.nixlore.dev>
References: <238654@nixpkgs.nixlore.dev> <238654.rc1239559837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238654#discussion_r1286905416
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5542,18 +5542,23 @@ with pkgs;
> [...]
> +      }
> +      # The throw is moved into the `makeSetupHook` derivation, so that its
> +      # outer level, but not its outPath can still be evaluated if the condition
> +      # doesn't hold. This ensures that splicing still can work correctly.
> +      (if (!stdenv.hostPlatform.canExecute stdenv.targetPlatform) then
> +        ../development/tools/build-managers/meson/emulator-hook.sh
> +       else
> +         throw "mesonEmulatorHook may only be added to nativeBuildInputs when the target binaries can't be executed, i.e. (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)");

Done!

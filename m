From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 28 Oct 2021 12:09:30 +0000
Message-ID: <143060.rc738324385@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.9e5d0a94581e@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.9e5d0a94581e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r738324385
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -257,16 +291,30 @@ in {
> [...]
>      }) cfg.emulatedSystems);
>      # TODO: add a nix.extraPlatforms option to NixOS!
>      nix.extraOptions = lib.mkIf (cfg.emulatedSystems != []) ''
>        extra-platforms = ${toString (cfg.emulatedSystems ++ lib.optional pkgs.stdenv.hostPlatform.isx86_64 "i686-linux")}
>      '';
>      nix.sandboxPaths = lib.mkIf (cfg.emulatedSystems != [])
> -      ([ "/run/binfmt" "${pkgs.bash}" ] ++ (map (system: dirOf (dirOf (getEmulator system))) cfg.emulatedSystems));
> +      ([ "/run/binfmt" "${pkgs.bash}" ] ++ (map (system: cfg.registrations.${system}.interpreterSandboxPath) cfg.emulatedSystems));

`bash` is not needed if we don't have the intermediate script.

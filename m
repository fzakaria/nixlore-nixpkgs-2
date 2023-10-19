From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitterentropy-rngd: init at 1.2.8
Date: Thu, 19 Oct 2023 15:30:54 +0000
Message-ID: <260275.rc1365740548@nixpkgs.nixlore.dev>
In-Reply-To: <260275.patch.e98a8367ecfa@nixpkgs.nixlore.dev>
References: <260275@nixpkgs.nixlore.dev> <260275.patch.e98a8367ecfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260275#discussion_r1365740548
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/jitterentropy-rngd.nix b/nixos/modules/services/security/jitterentropy-rngd.nix
> @@ -0,0 +1,17 @@
> [...]
> +  options.services.jitterentropy-rngd = {
> +    enable =
> +      lib.mkEnableOption (lib.mdDoc "jitterentropy-rngd service configuration");
> +    package = lib.mkPackageOptionMD pkgs "jitterentropy-rngd" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.packages = [ cfg.package ];

Does the package need to exist in the environment? I don't really see why people are going to use it manually if it's already running as a systemd service.

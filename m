From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitterentropy-rngd: init at 1.2.8
Date: Thu, 19 Oct 2023 20:10:33 +0000
Message-ID: <260275.rc1366054517@nixpkgs.nixlore.dev>
In-Reply-To: <260275.rc1365740548@nixpkgs.nixlore.dev>
References: <260275@nixpkgs.nixlore.dev> <260275.rc1365740548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260275#discussion_r1366054517
X-GitHub-Login: thillux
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

This is not the purpose of this line. It makes systemd services already contained in the package available for the module.

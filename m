From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 20 Jun 2023 16:39:46 +0000
Message-ID: <238777.rc1235527934@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1235527934
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,132 @@
> [...]
> +        '';
> +        boot.kernelModules = [ "esdm_es" ];
> +      })
> +
> +      #need the following lines for NixOS to recongnize, that it indeed should start these services
> +      (lib.mkIf cfg.serverEnable {
> +        systemd.services."esdm-server".wantedBy = [ "basic.target" ];
> +        systemd.services."esdm-server".serviceConfig = lib.attrsets.optionalAttrs cfg.verboseEnable {

Can't you use `lib.mkIf` here instead?
```suggestion
        systemd.services."esdm-server".serviceConfig = lib.mkIf cfg.verboseEnable {
```

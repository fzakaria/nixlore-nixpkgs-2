From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 22 Jun 2023 14:49:44 +0000
Message-ID: <238777.rc1238645089@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1235703823@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1235703823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1238645089
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,132 @@
> [...]
> +      })
> +
> +      (lib.mkIf cfg.cuseRandomEnable {
> +        systemd.services."esdm-cuse-random".wantedBy = [ "basic.target" ];
> +        systemd.services."esdm-cuse-random".serviceConfig = lib.attrsets.optionalAttrs cfg.verboseEnable {
> +          ExecStart = [
> +            " " # unset previous value defined in 'esdm-cuse-random.service.in'
> +            "${cfg.package}/bin/esdm-cuse-random -f -v 6"

Oh that's good. Thank you. I still have not gotten this to work with scriptArgs. I will leave it like it is now, unless there is someone else who wants to comment on that.

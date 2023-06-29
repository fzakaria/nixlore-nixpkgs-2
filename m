From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 29 Jun 2023 14:45:42 +0000
Message-ID: <238777.rc1246725619@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1246725619
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,138 @@
> [...]
> +        boot.kernelModules = [ "esdm_es" ];
> +
> +        #patch kernel (works for kernel version 6.3)
> +        boot.kernelPatches = [ ]
> +          ++ lib.lists.optionals linux_6_3 [
> +          {
> +            name = "esdm_sched_es_hook";
> +            patch = "${cfg.package}/share/linux_esdm_es/0001-ESDM-scheduler-entropy-source-hooks_6.4.patch";

Those are 6.4 only patches right? Why not exact match over 6.4 rather than saying >= 6.3 which will fail with our 6.5 RCs?

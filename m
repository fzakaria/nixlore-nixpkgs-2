From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/github-runners: use `mkMerge` for `serviceConfig`
Date: Sat, 14 Jan 2023 17:09:10 +0000
Message-ID: <209692.rc1070346282@nixpkgs.nixlore.dev>
In-Reply-To: <209692.rc1070316778@nixpkgs.nixlore.dev>
References: <209692@nixpkgs.nixlore.dev> <209692.rc1070316778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209692#discussion_r1070346282
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
> @@ -45,222 +45,224 @@ in
> [...]
> -  } // (
> -    lib.optionalAttrs (cfg.user != null) { User = cfg.user; }
> -  ) // cfg.serviceOverrides;
> +      # Note that this has some interactions with the User setting; so you may
> +      # want to consult the systemd docs if using both.
> +      DynamicUser = mkDefault true;
> +    }
> +    (mkIf (cfg.user != null) { User = cfg.user; })

`DynamicUser` is weird... it is valid to have `User` and `DynamicUser` set at the same time, and there's special handling for it in systemd.

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/github-runners: use `mkMerge` for `serviceConfig`
Date: Sat, 14 Jan 2023 17:17:32 +0000
Message-ID: <209692.rc1070348978@nixpkgs.nixlore.dev>
In-Reply-To: <209692.rc1070316778@nixpkgs.nixlore.dev>
References: <209692@nixpkgs.nixlore.dev> <209692.rc1070316778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209692#discussion_r1070348978
X-GitHub-Login: aanderse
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

Yes, but this is misleading from what the average NixOS user likely expects. When we provide a `user` and `group` option generally we mean we will provision the user or use an existing user. In addition the provided documentation disagrees...
> User under which to run the service. If null, will use a systemd dynamic user.

If I didn't read the source code I would assume this means the user will be created for me.

If we look at other NixOS modules it seems like *maybe* we should just remove this option and give an example in the service overrides option on how to use an existing user... 🤔

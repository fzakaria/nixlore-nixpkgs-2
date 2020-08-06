From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 18:15:40 +0000
Message-ID: <94804.rc466599026@nixpkgs.nixlore.dev>
In-Reply-To: <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466599026
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      uid = config.ids.uids.hercules-ci-agent;
> +      description = "Hercules CI Agent system user";
> +      isSystemUser = true;
> +    };
> +
> +    users.groups.hercules-ci-agent = mkIf (cfg.user == defaultUser) {
> +      gid = config.ids.gids.hercules-ci-agent;
> +    };

This is probably not needed if we use `DynamicUser`.

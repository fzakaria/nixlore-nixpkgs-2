From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Tue, 28 Jun 2022 14:37:06 +0000
Message-ID: <179425.rc908564838@nixpkgs.nixlore.dev>
In-Reply-To: <179425.patch.f5f338c8468a@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.patch.f5f338c8468a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r908564838
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,44 @@
> [...]
> +        PHYLACTERY_ADDRESS = "${cfg.host}:${toString cfg.port}";
> +        PHYLACTERY_LIBRARY = cfg.library;
> +      };
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ConditionPathExists = cfg.library;

What does it do if it isn't around?

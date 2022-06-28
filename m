From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Tue, 28 Jun 2022 19:32:47 +0000
Message-ID: <179425.rc908869851@nixpkgs.nixlore.dev>
In-Reply-To: <179425.rc908564319@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.rc908564319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r908869851
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,44 @@
> [...]
> +      };
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ConditionPathExists = cfg.library;
> +        DynamicUser = true;
> +        ExecStart = "${pkgs.phylactery}/bin/phylactery";

Well, if I wanted to override `pkgs.phylactery` I'd have to use a nixpkgs overlay, and that can effect other unrelated usages of `phylactery`. If instead I could set `config.services.phylactery.package` that would make it contained to `nixos/phylactery`.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 15 Jan 2021 01:08:22 +0000
Message-ID: <109414.rc557799534@nixpkgs.nixlore.dev>
In-Reply-To: <109414.patch.cea5fca27514@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.patch.cea5fca27514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r557799534
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,130 @@
> [...]
> +      description = "galene";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ pkgs.galene ];
> +
> +      preStart =
> +        ''
> +          mkdir -m 0700 -p ${cfg.stateDir}

Use `systemd-tmpfiles` rather than this approach

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Fri, 30 Apr 2021 12:28:11 +0000
Message-ID: <120940.rc623837980@nixpkgs.nixlore.dev>
In-Reply-To: <120940.patch.422f3a4ef34e@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.patch.422f3a4ef34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r623837980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -0,0 +1,167 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.self-deploy = {
> +      wantedBy = [ "multi-user.target" ];
> +
> +      requires = lib.mkIf (!(isPathType cfg.repository)) [ "network-online.target" ];

If the script runs by a cron we don't really need network at startup, right?

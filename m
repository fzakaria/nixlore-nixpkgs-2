From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Sat, 01 May 2021 02:28:16 +0000
Message-ID: <120940.rc624371144@nixpkgs.nixlore.dev>
In-Reply-To: <120940.rc623837980@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.rc623837980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r624371144
X-GitHub-Login: lambdadog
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

It's probably best to make it explicit that network is needed regardless I would argue. Probably will never be necessary, but there's something to be said for correctness.

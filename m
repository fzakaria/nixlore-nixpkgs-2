From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 29 Mar 2024 12:35:52 +0000
Message-ID: <247118.rc1544460920@nixpkgs.nixlore.dev>
In-Reply-To: <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1544460920
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/dashboard.nix b/nixos/modules/services/networking/netbird/dashboard.nix
> @@ -0,0 +1,175 @@
> [...]
> +    ;
> +
> +  toStringEnv = value: if isBool value then boolToString value else toString value;
> +
> +  cfg = config.services.netbird.server.dashboard;
> +
> +  # The derivation containing the templated dashboard
> +  finalDrv =

I think your ideas of making this a read-only option is actually quite good, as right now the whole module is useless for anyone not using `enableNginx`. By exposing this as a readable option, anyone could serve the templated dashboard with whatever web server they desire.

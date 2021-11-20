From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit (Part 1)
Date: Sat, 20 Nov 2021 22:42:03 +0000
Message-ID: <144553.rc753722638@nixpkgs.nixlore.dev>
In-Reply-To: <144553.rc753717668@nixpkgs.nixlore.dev>
References: <144553@nixpkgs.nixlore.dev> <144553.rc753717668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144553#discussion_r753722638
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,142 @@
> [...]
> +        documentation = [ "https://gitlab.com/famedly/conduit/" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = lib.mkMerge ([
> +          { CONDUIT_CONFIG = configFile; }
> +          cfg.extraEnvironment
> +        ]);
> +        serviceConfig = {
> +          DynamicUser = true;

I think I've gone as far as possible. If you know something else to try out, let me know. Upstreams don't usually have much knowledge about Systemd harderning, unfortunately.

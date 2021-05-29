From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: init
Date: Sat, 29 May 2021 15:59:54 +0000
Message-ID: <123432.rc641954523@nixpkgs.nixlore.dev>
In-Reply-To: <123432.rc640624889@nixpkgs.nixlore.dev>
References: <123432@nixpkgs.nixlore.dev> <123432.rc640624889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123432#discussion_r641954523
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,95 @@
> [...]
> +                (attrNames tunnel.ingress)) ++ [{ service = tunnel.default; }];
> +            };
> +            mkConfigFile = pkgs.writeText "cloudflared.yml" (builtins.toJSON fullConfig);
> +          in
> +          nameValuePair "cloudflared-tunnel-${name}" ({
> +            after = [ "network.target" ];
> +            wantedBy = [ "multi-user.target" ];
> +            serviceConfig = {

Ideally we could use `LoadCredential` to avoid the need for a dedicated user, but @happysalada has some less than happy experiences with that on NixOS atm... see https://github.com/systemd/systemd/issues/19604 for an ongoing discussion.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Wed, 24 May 2023 15:19:37 +0000
Message-ID: <213510.rc1204373509@nixpkgs.nixlore.dev>
In-Reply-To: <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1204373509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -534,13 +552,53 @@ in
> [...]
> +              type = bool;
> +              description = lib.mdDoc "Enable PROXY protocol.";
> +              default = false;
> +            };
> +            extraParameters = mkOption {
> +              type = nullOr (listOf str);
> +              description = lib.mdDoc "Extra parameters of this listen directive.";
> +              default = null;

Is empty list a nicer default?

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cloudflared: init
Date: Sat, 16 Oct 2021 11:46:30 +0000
Message-ID: <141330.rc730252498@nixpkgs.nixlore.dev>
In-Reply-To: <141330.patch.c93cb35be166@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev> <141330.patch.c93cb35be166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330#discussion_r730252498
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,58 @@
> [...]
> +            credentials-file = "/var/lib/cloudflared/505c8dd1-e4fb-4ea4-b909-26b8f61ceaaf.json";
> +          }
> +        '';
> +      };
> +
> +      configFile = mkOption {
> +        type = types.path;
> +        description = "Path to cloudflared config.yaml.";

Please explain to users why they might want this option. Someone might get confused on why this exists. Be sure to explain they are mutually exclusive.

Also: why does this option exist? What does it offer above the `settings` option?

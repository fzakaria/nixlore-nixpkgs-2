From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 02 Apr 2023 21:41:58 +0000
Message-ID: <218545.rc1155379297@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1125704529@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1125704529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1155379297
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,341 @@
> [...]
> +        default = true;
> +      };
> +
> +      localToRemote = mkOption {
> +        description = mdDoc "Hosts and ports to listen on, plus the remote hosts and ports to forward traffic to.";
> +        type = types.listOf types.str;
> +        default = [];
> +        example = [ "127.0.0.1:8080:127.0.0.1:8080" ];

better yet: make this a submodule type with four attrs that explicitly state what they are. that not only avoids confusion but lets you add proper types for each part.

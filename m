From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Thu, 09 Mar 2023 23:56:39 +0000
Message-ID: <220325.rc1131773619@nixpkgs.nixlore.dev>
In-Reply-To: <220325.patch.63e74e8b6e13@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev> <220325.patch.63e74e8b6e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#discussion_r1131773619
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -159,6 +159,7 @@ let
>          api_url = "http://${config.services.dockerRegistry.listenAddress}:${toString config.services.dockerRegistry.port}/";
>          issuer = cfg.registry.issuer;
>        };
> +      elasticsearch.indexer_path = "${pkgs.gitlab-elasticsearch-indexer}/bin/gitlab-elasticsearch-indexer";

this unconditionnaly adds it to closure, cant it be passed via extraConfig instead ? or maybe it warrants a dedicated option

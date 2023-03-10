From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Fri, 10 Mar 2023 14:39:05 +0000
Message-ID: <220325.rc1132461790@nixpkgs.nixlore.dev>
In-Reply-To: <220325.rc1131773619@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev> <220325.rc1131773619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#discussion_r1132461790
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -159,6 +159,7 @@ let
>          api_url = "http://${config.services.dockerRegistry.listenAddress}:${toString config.services.dockerRegistry.port}/";
>          issuer = cfg.registry.issuer;
>        };
> +      elasticsearch.indexer_path = "${pkgs.gitlab-elasticsearch-indexer}/bin/gitlab-elasticsearch-indexer";

I've thought about it a bit, we should only add this if we are running the non open source version (e.i. `pkgs.gitlab-ee`), as this feature requires an enterprise or ultimate license. 

It should be possible to detect if the module is using gitlab-ee with something like `cfg.packages.gitlab.gitlabEnv.FOSS_ONLY == "false"`, but I'm unsure if this is the best way to detect this.

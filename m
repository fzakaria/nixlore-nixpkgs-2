From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Mon, 29 Jun 2020 11:31:10 +0000
Message-ID: <91734.rc446899481@nixpkgs.nixlore.dev>
In-Reply-To: <91734.patch.210b0238e853@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev> <91734.patch.210b0238e853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#discussion_r446899481
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,71 @@
> [...]
> +      environment = {
> +        JBOSS_BASE_DIR= jbossBaseDir;
> +      };
> +
> +      serviceConfig = {
> +        User = "${cfg.user}";
> +        Group = "${cfg.group}";
> +        TimeoutStartSec=60;

- please be consistent with spacing
- is `60` sufficient? I ask because I see `600` here: https://www.techrunnr.com/how-to-set-up-a-keycloak-server-in-linux/ and we're dealing with `java`, which can take a while...

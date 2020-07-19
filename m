From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Sun, 19 Jul 2020 12:56:24 +0000
Message-ID: <91734.rc456905727@nixpkgs.nixlore.dev>
In-Reply-To: <91734.rc446899481@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev> <91734.rc446899481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#discussion_r456905727
X-GitHub-Login: ngerstle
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

I've applied https://github.com/nix-community/nixpkgs-fmt, hope that helps with the spacing?

I'm hesitant to have more than 60s- I'd like to make sure it's faster than that, even with java, as I get pretty annoyed by some of the other slow to start/terminate services I end up having around.

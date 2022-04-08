From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: Switch to the new Quarkus version of Keycloak
Date: Fri, 08 Apr 2022 23:37:31 +0000
Message-ID: <167378.rc846539971@nixpkgs.nixlore.dev>
In-Reply-To: <167378.rc843284393@nixpkgs.nixlore.dev>
References: <167378@nixpkgs.nixlore.dev> <167378.rc843284393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167378#discussion_r846539971
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -752,41 +598,37 @@ in
>                  "mysql.service"
>                ]
>                else [ ];
> +            secretPaths = catAttrs "_secret" (collect isSecret cfg.settings);
> +            mkSecretReplacement = file: ''
> +              replace-secret ${hashString "sha256" file} $CREDENTIALS_DIRECTORY/${baseNameOf file} /run/keycloak/conf/keycloak.conf
> +            '';
> +            secretReplacements = lib.concatMapStrings mkSecretReplacement secretPaths;

I see the value- I'm a bit leery of introducing a particular pattern for a few modules as one of many, but we need something, and shouldn't block changes until there's strong consensus..

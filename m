From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: acme-related improvements migrated from sources linked in PR description.
Date: Fri, 22 Sep 2023 11:25:12 +0000
Message-ID: <196939.rc1334254107@nixpkgs.nixlore.dev>
In-Reply-To: <196939.rc1317971484@nixpkgs.nixlore.dev>
References: <196939@nixpkgs.nixlore.dev> <196939.rc1317971484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196939#discussion_r1334254107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -275,16 +275,23 @@ let
>          redirectListen = filter (x: !x.ssl) defaultListen;
>  
>          acmeLocation = optionalString (vhost.enableACME || vhost.useACMEHost != null) ''
> +          # Hide /acme-challenge subdirectory and return 404 on all requests.
> +          # It is somewhat more secure than letting Nginx return 403.

This is not more secure, it just hides more that the acme-challenge is used

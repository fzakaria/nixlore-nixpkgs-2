From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: support nginx
Date: Fri, 09 Jun 2023 12:33:12 +0000
Message-ID: <232536.rc1224241644@nixpkgs.nixlore.dev>
In-Reply-To: <232536.patch.02a9f9de4992@nixpkgs.nixlore.dev>
References: <232536@nixpkgs.nixlore.dev> <232536.patch.02a9f9de4992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232536#discussion_r1224241644
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -140,6 +141,50 @@ in
> [...]
> +            ui = "http://127.0.0.1:${toString cfg.ui.port}";
> +            backend = "http://127.0.0.1:${toString cfg.settings.port}";
> +          in {
> +            "~ ^/(api|pictrs|feeds|nodeinfo|.well-known)" = {
> +              # backend requests
> +              proxyPass = backend;
> +              proxyWebsockets = true;
> +              extraConfig = ''

You can probably use `recommendedProxySettings = true` for the same effect.

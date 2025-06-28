From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Sat, 28 Jun 2025 17:17:31 +0000
Message-ID: <218020.rc2173441561@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc2169590052@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc2169590052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r2173441561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -724,6 +795,97 @@ in
> [...]
> +                ''
> +                + nginxCommonHeaders;
> +            };
> +
> +            "@gitea" = {
> +              priority = 300;
> +              proxyPass = "http://gitea";
> +              recommendedProxySettings = true;

see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L259-L261

gitea doesn't use websockets despite their docs suggesting.

That doesn't really matter if there are extra headers set. We don't want to duplicate big parts if there is a standard option for that.

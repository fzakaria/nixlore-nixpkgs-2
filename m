From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Tue, 01 Jul 2025 13:02:12 +0000
Message-ID: <218020.rc2177550444@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc2169590052@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc2169590052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r2177550444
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

It really makes no big difference and recommendedProxySettings is exactly the option which is meant to be used here. We don't want to micromanage those headers and run into a situation where we want to separately update them with the same changes as in nginx.

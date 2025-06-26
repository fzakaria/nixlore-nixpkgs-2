From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Thu, 26 Jun 2025 17:47:23 +0000
Message-ID: <218020.rc2169590052@nixpkgs.nixlore.dev>
In-Reply-To: <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r2169590052
X-GitHub-Login: Izorkin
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

These headings are not here:
```
  proxy_set_header Upgrade $http_upgrade;
  proxy_set_header Connection $http_connection;
```
And there are many other unnecessary parameters.

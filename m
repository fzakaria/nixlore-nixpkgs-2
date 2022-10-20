From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: add nginx configuration
Date: Thu, 20 Oct 2022 11:37:55 +0000
Message-ID: <191061.rc1000512327@nixpkgs.nixlore.dev>
In-Reply-To: <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
References: <191061@nixpkgs.nixlore.dev> <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191061#discussion_r1000512327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -441,6 +458,269 @@ in {
> [...]
> +          extraConfig = ''
> +            client_max_body_size                        6M;
> +            add_header X-File-Maximum-Size              4M always;
> +          '';
> +        };
> +
> +        locations."@api" = {
> +          proxyPass = "http://127.0.0.1:${toString(cfg.listenHttp)}";

```suggestion
          proxyPass = "http://127.0.0.1:${toString cfg.listenHttp}";
```

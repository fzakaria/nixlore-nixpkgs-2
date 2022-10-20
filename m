From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: add nginx configuration
Date: Thu, 20 Oct 2022 11:38:03 +0000
Message-ID: <191061.rc1000512464@nixpkgs.nixlore.dev>
In-Reply-To: <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
References: <191061@nixpkgs.nixlore.dev> <191061.patch.abdcfec3a0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191061#discussion_r1000512464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -441,6 +458,269 @@ in {
> [...]
> +            client_max_body_size                        0;
> +            proxy_request_buffering                     off;
> +          '';
> +        };
> +
> +        locations."~ ^/api/v1/videos/(upload|([^/]+/studio/edit))$" = {
> +          tryFiles = "/dev/null @api";
> +          root = "${cfg.settings.storage.tmp}";

```suggestion
          root = cfg.settings.storage.tmp;
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Mon, 06 Mar 2023 00:39:32 +0000
Message-ID: <218020.rc1125767914@nixpkgs.nixlore.dev>
In-Reply-To: <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1125767914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -454,6 +471,41 @@ in
> [...]
> +
> +        locations."${cfg.settings.server.STATIC_URL_PREFIX}/assets/" = {
> +          alias = "${cfg.package.data}/public/";
> +          tryFiles = "$uri =404";
> +
> +          extraConfig = ''
> +            ${nginxCommonHeaders}
> +          '';

```suggestion
          extraConfig = nginxCommonHeaders;
```
nit

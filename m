From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: add nginx option
Date: Fri, 13 Oct 2023 06:15:06 +0000
Message-ID: <255776.rc1357809674@nixpkgs.nixlore.dev>
In-Reply-To: <255776.patch.55b237325cfc@nixpkgs.nixlore.dev>
References: <255776@nixpkgs.nixlore.dev> <255776.patch.55b237325cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255776#discussion_r1357809674
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -503,6 +533,62 @@ in
> [...]
> +          # Deny access to deleted images folder
> +          "/w/images/deleted".extraConfig = ''
> +            deny all;
> +          '';
> +          # MediaWiki assets (usually images)
> +          "~ ^/w/resources/(assets|lib|src)" = {
> +            tryFiles = "$uri =404";
> +            extraConfig = ''

This should have been

```suggestion
            extraConfig = ''
              rewrite ^/w(/.*) $1 break;
```

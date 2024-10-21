From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Mon, 21 Oct 2024 13:23:04 +0000
Message-ID: <198130.rc1808817515@nixpkgs.nixlore.dev>
In-Reply-To: <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1808817515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -906,39 +922,185 @@ in {
> [...]
>          locations."/" = {
> -          tryFiles = "$uri @proxy";
> +          tryFiles = "$uri @mastodon";
> +          priority = 1100;
> +
> +          extraConfig = ''
> +            ${nginxCommonHeaders}
> +          '';

```suggestion
          extraConfig = nginxCommonHeaders;
```
nit

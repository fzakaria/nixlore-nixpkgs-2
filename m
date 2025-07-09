From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Wed, 09 Jul 2025 17:49:42 +0000
Message-ID: <198130.rc2195653295@nixpkgs.nixlore.dev>
In-Reply-To: <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r2195653295
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -1063,44 +1086,191 @@ in
> [...]
> +                add_header Cache-Control 'public, max-age=2419200, immutable';
> +                add_header Content-Security-Policy "default-src 'none'; form-action 'none'";
> +                add_header X-Content-Type-Options 'nosniff';
> +                ${nginxCommonHeaders}
> +              '';
> +            };
> +
> +            locations."^~ /api/v1/streaming/" = {

To match [upstream](https://github.com/mastodon/mastodon/pull/19896/files), this should be: 
```suggestion
            locations."^~ /api/v1/streaming" = {
```

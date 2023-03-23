From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Thu, 23 Mar 2023 13:31:14 +0000
Message-ID: <198130.rc1146203093@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1144073143@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1144073143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1146203093
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -700,28 +714,157 @@ in {
> [...]
> +
> +          extraConfig = ''
> +            add_header Cache-Control 'public, max-age=604800, must-revalidate';
> +            ${nginxCommonHeaders}
> +          '';
> +        };
> +
> +        locations."^~ /assets/" = {

Okay, sounds like a sufficient benefit to me to differ from upstream here :+1:

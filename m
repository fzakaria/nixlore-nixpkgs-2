From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sun, 02 Apr 2023 19:12:17 +0000
Message-ID: <198130.rc1155361185@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1144080002@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1144080002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1155361185
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -700,28 +714,157 @@ in {
> [...]
> +            ''}
> +
> +            tcp_nodelay on;
> +          '';
>          };
> +
> +        extraConfig = ''
> +          add_header Strict-Transport-Security 'max-age=63072000; includeSubDomains';

Wasn't it the point of this exact PR you linked, that this header outside location directives should be removed? https://github.com/mastodon/mastodon/pull/19018/files

Please let's just follow current upstream for now. Just for the sake of maintainability.

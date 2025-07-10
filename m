From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Thu, 10 Jul 2025 16:01:57 +0000
Message-ID: <198130.rc2198144806@nixpkgs.nixlore.dev>
In-Reply-To: <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.patch.a920a83c0bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r2198144806
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -1063,44 +1086,191 @@ in
> [...]
> +                add_header Content-Security-Policy "default-src 'none'; form-action 'none'";
> +                add_header X-Content-Type-Options 'nosniff';
> +                ${nginxCommonHeaders}
> +              '';
> +            };
> +
> +            locations."^~ /api/v1/streaming/" = {
> +              proxyPass = "http://mastodon-streaming/";

Same here, [upstream](https://github.com/mastodon/mastodon/blob/v4.4.1/dist/nginx.conf#L137) has no trailing `/`.

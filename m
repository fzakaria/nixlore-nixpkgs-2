From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 04 Jul 2023 14:46:48 +0000
Message-ID: <198130.rc1252127521@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1251934720@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1251934720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1252127521
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -141,6 +141,22 @@ let
>      })
>    ) cfg.sidekiqProcesses;
>  
> +  nginxCommonHeaders = ''
> +    add_header Strict-Transport-Security 'max-age=63072000; includeSubDomains';
> +  ''
> +    # Mastodon in upstream is not supported HTTP3 protocol.

Fixed.
It won't break. I've been using the HTTP3 protocol on my copy for a long time.

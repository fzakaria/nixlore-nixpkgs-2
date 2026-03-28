From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sat, 28 Mar 2026 18:21:05 +0000
Message-ID: <198130.rc3005139349@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc2616570934@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc2616570934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r3005139349
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -248,6 +248,29 @@ let
>      }) (lib.range 1 cfg.streamingProcesses)
>    );
>  
> +  nginxCommonHeaders =
> +    ''
> +      add_header Strict-Transport-Security 'max-age=31536000';

In upstream mastodon this header is used.

From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: clear clients Connection headers
Date: Sat, 15 Oct 2022 15:42:04 +0000
Message-ID: <196154.rc996321753@nixpkgs.nixlore.dev>
In-Reply-To: <196154.patch.2d3efd330141@nixpkgs.nixlore.dev>
References: <196154@nixpkgs.nixlore.dev> <196154.patch.2d3efd330141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196154#discussion_r996321753
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -56,7 +56,7 @@ let
>      REDIRECT_STATUS   = "200";
>    };
>  
> -  recommendedProxyConfig = pkgs.writeText "nginx-recommended-proxy-headers.conf" ''
> +  recommendedProxyConfig = ''

This should be reverted, IMO, it keeps the generated text size down.

Open to discussion, though. Why do you think this is better?

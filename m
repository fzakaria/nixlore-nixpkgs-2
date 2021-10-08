From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: support proxy
Date: Fri, 08 Oct 2021 01:24:41 +0000
Message-ID: <140746.rc724637098@nixpkgs.nixlore.dev>
In-Reply-To: <140746.rc724545611@nixpkgs.nixlore.dev>
References: <140746@nixpkgs.nixlore.dev> <140746.rc724545611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140746#discussion_r724637098
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opendht/default.nix b/pkgs/development/libraries/opendht/default.nix
> @@ -1,8 +1,28 @@
> [...]
> +, fmt ? null
> +, enableProxyServer ? false
> +, enableProxyClient ? false
> +, enablePushNotifications ? false
>  }:
>  
> +assert enableProxyServer || enableProxyClient
> +  -> jsoncpp != null && restinio != null && http-parser != null && openssl != null && fmt != null;

Could you tell me why this is not needed? Thanks!

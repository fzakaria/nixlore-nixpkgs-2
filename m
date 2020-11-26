From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Thu, 26 Nov 2020 09:59:06 +0000
Message-ID: <104889.rc530907888@nixpkgs.nixlore.dev>
In-Reply-To: <104889.rc530600869@nixpkgs.nixlore.dev>
References: <104889@nixpkgs.nixlore.dev> <104889.rc530600869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889#discussion_r530907888
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15593,12 +15593,22 @@ let
> [...]
> +          -e '/check_zk_version/d'
> +    '';
> +    # Make the async API accessible
> +    NIX_CFLAGS_COMPILE = "-DTHREADED";
> +    NIX_CFLAGS_LINK = "-lzookeeper_mt";
>      meta = {
> -      maintainers = [ maintainers.limeytexan ];
> +      maintainers = [ maintainers.limeytexan maintainers.ztzg ];

Done.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/code-server: add tests and more command line options
Date: Fri, 19 May 2023 14:41:09 +0000
Message-ID: <232360.rc1199045497@nixpkgs.nixlore.dev>
In-Reply-To: <232360.patch.2c95ebadf3d0@nixpkgs.nixlore.dev>
References: <232360@nixpkgs.nixlore.dev> <232360.patch.2c95ebadf3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232360#discussion_r1199045497
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -131,9 +230,8 @@ in {
> [...]
>  
> -    users.groups."${defaultGroup}" = mkIf (cfg.group == defaultGroup) { };
> -
> +    users.groups."${defaultGroup}" = lib.mkIf (cfg.group == defaultGroup) { };
>    };
>  
> -  meta.maintainers = with maintainers; [ stackshadow ];
> +  meta.maintainers = [ lib.maintainers.stackshadow ];

consider adding yourself as a maintainer given you maintain the test

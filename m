From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grocy: 4.0.0 -> 4.0.2
Date: Sat, 19 Aug 2023 22:12:22 +0000
Message-ID: <250224.rc1299273504@nixpkgs.nixlore.dev>
In-Reply-To: <250224.patch.0138e327c1e3@nixpkgs.nixlore.dev>
References: <250224@nixpkgs.nixlore.dev> <250224.patch.0138e327c1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250224#discussion_r1299273504
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -130,6 +130,16 @@ in {
>        };
>      };
>  
> +    # After an update of grocy, the viewcache needs to be deleted. Otherwise grocy will not work
> +    # https://github.com/grocy/grocy#how-to-update
> +    systemd.services.grocy-setup = {
> +      wantedBy = [ "multi-user.target" ];
> +      before = [ "phpfpm-nextcloud.service" ];

nextcloud?

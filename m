From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 17 Aug 2022 10:17:47 +0000
Message-ID: <162484.rc947747738@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc936719006@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc936719006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r947747738
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +          port = 6981;
> +        }];
> +      };
> +      # You want that ip-from-header in the nginx setup case
> +      # so it's not set to 127.0.0.1.
> +      # using a port above 1024 allows you to avoid needing CAP_NET_BIND_SERVICE
> +      defaultText = lib.literalExpression ''
> +        {ip-from-header = true; listeners = [{host = "*4"; port = 6981;}];}

This is now formatted (copied from above)

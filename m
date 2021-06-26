From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 23:00:54 +0000
Message-ID: <126531.rc659235459@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc659224353@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc659224353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659235459
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,167 @@
> [...]
> +          extraConfig = ''
> +            client_max_body_size 20M;
> +          '';
> +        };
> +      };
> +    };
> +
> +    environment.etc."vikunja/config.json".source = configFile;

Ah, thanks for the indirect hint. In this line is specified that the file in `configFile` is linked to `/etc/vikunja/config.json`. But that should be `/etc/vikunja/config.yaml`. I changed that.

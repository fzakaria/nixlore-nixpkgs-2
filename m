From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: update deprecated setting
Date: Fri, 03 Dec 2021 12:58:05 +0000
Message-ID: <148389.rc761912297@nixpkgs.nixlore.dev>
In-Reply-To: <148389.patch.8e92c6c51019@nixpkgs.nixlore.dev>
References: <148389@nixpkgs.nixlore.dev> <148389.patch.8e92c6c51019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148389#discussion_r761912297
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -232,26 +237,24 @@ in
> [...]
> +            User = if cfg.dropPrivileges then "consul" else null;
> +            Restart = "on-failure";
> +          };
>          };
> -      };
> -    })
> -
> -  ]);

Please keep closing parentheses matching with their levels of introduction, and the `(mkIf (...` block on the same indentation level as the preceding list element. Otherwise it's difficult to see which elements are in the list.

I suspect an auto-formatter made a wrong decision here.

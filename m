From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptimed nixos/uptimed: switch to /var/lib/ and fix perms
Date: Sun, 25 Jul 2021 13:19:04 +0000
Message-ID: <131020.rc676145557@nixpkgs.nixlore.dev>
In-Reply-To: <131020.patch.bd8eeec9c0e8@nixpkgs.nixlore.dev>
References: <131020@nixpkgs.nixlore.dev> <131020.patch.bd8eeec9c0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131020#discussion_r676145557
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/uptimed.nix b/nixos/modules/services/system/uptimed.nix
> @@ -21,12 +21,21 @@ in
> [...]
> +    ];
> +
>      users.users.uptimed = {
>        description = "Uptimed daemon user";
>        home        = stateDir;
>        createHome  = true;
>        uid         = config.ids.uids.uptimed;
> +      group       = "uptimed";

Awesome! 👍

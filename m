From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pounce: init module
Date: Sun, 13 Mar 2022 19:49:43 +0000
Message-ID: <163862.rc825495537@nixpkgs.nixlore.dev>
In-Reply-To: <163862.rc825324328@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev> <163862.rc825324328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862#discussion_r825495537
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
> @@ -0,0 +1,224 @@
> [...]
> +    };
> +
> +    users.users = optionalAttrs (cfg.user == defaultUser) {
> +      ${defaultUser} =
> +        { description = "Pounce server daemon owner";
> +          group = cfg.group;
> +          home = cfg.dataDir;
> +          isNormalUser = true;

you'll also have to set `StateDirectory` (which *does* eliminate the `dataDir` option we had previously associated with `RuntimeDirectory` by brainfart) so systemd can set the necessary permission on the data set during service startup.

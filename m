From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 10 May 2023 23:41:40 +0000
Message-ID: <225877.rc1190479138@nixpkgs.nixlore.dev>
In-Reply-To: <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1190479138
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -34,6 +34,9 @@ Keep an old app running and swap the ports when the new one is booted.
>            host = "*4";
>            port = 6981;
>          }];
> +        # rotate-logs = false; emits keter logs and it's applications to stderr
> +        # which allows journald to capture them.
> +        rotate-logs = false;
>        };

I'm not sure if `default` for this option is going to be recursive. Please observe [this pattern](https://github.com/ckiee/nixpkgs/blob/3e272a4f63a46813bf95e3fca23684dc8049d9a3/nixos/modules/services/web-servers/garage.nix#L33-L59) where we can document individual options of a `settings`-esque configuration.

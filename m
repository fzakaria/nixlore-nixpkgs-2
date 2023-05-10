From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 10 May 2023 23:49:12 +0000
Message-ID: <225877.rc1190482314@nixpkgs.nixlore.dev>
In-Reply-To: <225877.rc1190479138@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.rc1190479138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1190482314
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

To be clearer, what I mean is I don't know what if `rotate-logs`'s default would stay as `false` when you change something else under `globalKeterConfig`. Like if you set:
```nix
services.keter.globalKeterConfig.some-other-option = "blep";
```
Will that keep `rotate-logs`? I'm rusty.

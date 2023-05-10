From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 10 May 2023 14:32:21 +0000
Message-ID: <225877.rc1190003424@nixpkgs.nixlore.dev>
In-Reply-To: <225877.rc1183705203@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.rc1183705203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1190003424
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -34,17 +34,21 @@ Keep an old app running and swap the ports when the new one is booted.
> [...]
>          }];
> +        rotate-logs= false;
>        };
>        # You want that ip-from-header in the nginx setup case
>        # so it's not set to 127.0.0.1.
>        # using a port above 1024 allows you to avoid needing CAP_NET_BIND_SERVICE
> +      # rotate-logs = false; emits keter logs and it's applications to stderr
> +      # which allows journald to capture them.

L39 to 41 seemed to explain the defaultText options in a similar way, I followed this pattern.

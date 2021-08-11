From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: support foo-over-udp encapsulation
Date: Wed, 11 Aug 2021 15:28:41 +0000
Message-ID: <133486.rc686941780@nixpkgs.nixlore.dev>
In-Reply-To: <133486.patch.3e444d4022fc@nixpkgs.nixlore.dev>
References: <133486@nixpkgs.nixlore.dev> <133486.patch.3e444d4022fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133486#discussion_r686941780
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -380,6 +380,50 @@ let
> [...]
> +              fou5-fou-encap.after = after;
> +            };
> +      };
> +      testScript = { ... }:
> +        ''
> +          machine.wait_for_unit("network.target")
> +          machine.succeed("ip addr >&2")
> +          fous = machine.succeed("ip fou show")

You are aware of the JSON output option of `ip`? You could make this check "proper". This is likely good enough but just in case you want to go the extra mile.

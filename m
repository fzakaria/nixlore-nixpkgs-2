From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sun, 18 Jun 2023 16:59:50 +0000
Message-ID: <234615.rc1233339717@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233339717
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dconf.nix b/nixos/tests/dconf.nix
> @@ -0,0 +1,32 @@
> [...]
> +        ];
> +      };
> +    };
> +
> +    testScript = ''
> +      machine.succeed("test $(dconf read -d /test/not/locked) == 1")
> +      machine.succeed("test $(dconf read -d /test/is/locked) == 'locked'")
> +      machine.fail("dconf write /test/is/locked \"@s 'unlocked'\"")

Also try writing to an unlocked value?

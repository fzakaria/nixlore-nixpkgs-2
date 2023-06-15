From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: adds support for lib.extend
Date: Thu, 15 Jun 2023 14:02:03 +0000
Message-ID: <235874.rc1231068102@nixpkgs.nixlore.dev>
In-Reply-To: <235874.patch.933851135002@nixpkgs.nixlore.dev>
References: <235874@nixpkgs.nixlore.dev> <235874.patch.933851135002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235874#discussion_r1231068102
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/lib-extend.nix b/nixos/tests/nixos-test-driver/lib-extend.nix
> @@ -0,0 +1,32 @@
> [...]
> +      };
> +    };
> +
> +    testScript = { nodes }:
> +      ''
> +        start_all()
> +        machine.succeed('grep dave /etc/got-lib-overlay')
> +      '';

```suggestion
    # We don't need to run an actual test. Instead we build the `machine` configuration
    # and call it a day, because that already proves that `lib` is wired up correctly.
    # See the attrset returned at the bottom of this file.
    testScript = "";
```

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add option for explicitly named network interfaces
Date: Sat, 28 Jan 2023 20:10:25 +0000
Message-ID: <178290.rc1089804231@nixpkgs.nixlore.dev>
In-Reply-To: <178290.patch.6ae3e7695e27@nixpkgs.nixlore.dev>
References: <178290@nixpkgs.nixlore.dev> <178290.patch.6ae3e7695e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178290#discussion_r1089804231
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -947,30 +933,26 @@ let
> [...]
>        testScript = ''
>          machine.succeed("udevadm settle")
>          print(machine.succeed("ip link show dev custom_name"))
>        '';
> -    };
> +    } else {
> +      name = "RenameInterface";
> +      testScript = "";

this is unfinished

```
> nixosTests.networking.scripted.rename
error: The option `nodes' is used but not defined.
```

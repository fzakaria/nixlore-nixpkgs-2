From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add option for explicitly named network interfaces
Date: Sun, 29 Jan 2023 13:34:20 +0000
Message-ID: <178290.rc1089960282@nixpkgs.nixlore.dev>
In-Reply-To: <178290.rc1089804231@nixpkgs.nixlore.dev>
References: <178290@nixpkgs.nixlore.dev> <178290.rc1089804231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178290#discussion_r1089960282
X-GitHub-Login: raphaelr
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

Fixed by https://github.com/NixOS/nixpkgs/pull/213371

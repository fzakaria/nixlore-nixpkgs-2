From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 19 Sep 2023 05:02:51 +0000
Message-ID: <221628.rc1329579121@nixpkgs.nixlore.dev>
In-Reply-To: <221628.rc1176202357@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev> <221628.rc1176202357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1329579121
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/microsoft-identity-broker.nix b/nixos/tests/microsoft-identity-broker.nix
> @@ -0,0 +1,16 @@
> [...]
> +  nodes.machine =
> +    { pkgs, ... }:
> +    { services.intune.enable=true;
> +    };
> +
> +  testScript = ''
> +    start_all()
> +    machine.succeed("systemctl start microsoft-identity-device-broker.service")

I would love to, but how it works isn't defined anywhere. And the user facing interface requires a network and a Microsoft account.

We could make tests based on reversing how it works, but that doesn't feel like a sustainable use of time.

This catches the real obvious we broke the Java

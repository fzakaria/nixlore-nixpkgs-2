From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Mon, 02 Oct 2023 07:03:11 +0000
Message-ID: <221628.rc1342337279@nixpkgs.nixlore.dev>
In-Reply-To: <221628.rc1176202357@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev> <221628.rc1176202357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1342337279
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

I've expanded the test to cover more of the intune binaries

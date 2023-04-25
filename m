From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 25 Apr 2023 08:44:54 +0000
Message-ID: <221628.rc1176202357@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1176202357
X-GitHub-Login: SuperSandro2000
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

We should test more than just that the package starts

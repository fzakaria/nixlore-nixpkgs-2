From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sun, 19 Mar 2023 13:15:48 +0000
Message-ID: <221321.rc1141358803@nixpkgs.nixlore.dev>
In-Reply-To: <221321.rc1141150571@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev> <221321.rc1141150571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#discussion_r1141358803
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,75 @@
> [...]
> +      ];
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.keyd}/bin/keyd";
> +        Restart = "always";
> +
> +        # Hardening
> +        CapabilityBoundingSet = "";

system-wide services can be run as any user you want. maybe have a look at [kanata](https://github.com/NixOS/nixpkgs/blob/b573a7f69484a7d213680abb70b4f95bdc28eee5/nixos/modules/services/hardware/kanata.nix#L88), it manages input remapping with almost no privileges apart from accessing the input devices.

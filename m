From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sun, 19 Mar 2023 13:10:44 +0000
Message-ID: <221321.rc1141357703@nixpkgs.nixlore.dev>
In-Reply-To: <221321.rc1141150571@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev> <221321.rc1141150571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#discussion_r1141357703
X-GitHub-Login: woojiq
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

> keyd attempts to solve this problem by providing a flexible **_system wide_** daemon which remaps keys using kernel level input primitives (evdev, input).

Afaik, system-wide services can only run as root. Did you mean that?

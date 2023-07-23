From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Sun, 23 Jul 2023 17:09:09 +0000
Message-ID: <245005.rc1271481989@nixpkgs.nixlore.dev>
In-Reply-To: <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1271481989
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,71 @@
> [...]
> +        conflicts = [ "monado-dev.service" ];
> +
> +        unitConfig.ConditionUser = "!root";
> +
> +        environment = {
> +          XRT_COMPOSITOR_LOG = "debug";
> +          XRT_PRINT_OPTIONS = "on";
> +          IPC_EXIT_ON_DISCONNECT = "off";

These should probably be optional and off by default, not?

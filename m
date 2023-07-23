From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Sun, 23 Jul 2023 17:39:31 +0000
Message-ID: <245005.rc1271486661@nixpkgs.nixlore.dev>
In-Reply-To: <245005.rc1271481989@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.rc1271481989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1271486661
X-GitHub-Login: Scrumplex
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

These are the default values of the upstream unit configuration: https://gitlab.freedesktop.org/monado/monado/-/blob/f84353ded3c5ecb08b763a3e061488b2b73a6b3b/src/xrt/targets/service/monado.in.service

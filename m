From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Fri, 12 Jan 2024 10:30:31 +0000
Message-ID: <245005.rc1450206812@nixpkgs.nixlore.dev>
In-Reply-To: <245005.rc1438316120@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.rc1438316120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1450206812
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,93 @@
> [...]
> +          XRT_COMPOSITOR_LOG = mkDefault "debug";
> +          XRT_PRINT_OPTIONS = mkDefault "on";
> +          IPC_EXIT_ON_DISCONNECT = mkDefault "off";
> +        };
> +
> +        serviceConfig = {
> +          ExecStart = "${config.security.wrapperDir}/monado-service";
> +          Restart = "no";

Okay I could reproduce this issue!

It happens when Monado fails to start, while an OpenXR app tries to connect to the socket. I remember that there was some option for this in `systemd.socket` to prevent socket messages from rapidly issuing start requests

From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/esphome: init module
Date: Wed, 05 Apr 2023 15:03:23 +0000
Message-ID: <222617.rc1158650057@nixpkgs.nixlore.dev>
In-Reply-To: <222617.rc1158455213@nixpkgs.nixlore.dev>
References: <222617@nixpkgs.nixlore.dev> <222617.rc1158455213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222617#discussion_r1158650057
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +    allowedDevices = mkOption {
> +      default = [];
> +      example = [{ node = "/dev/serial/by-id/usb-Silicon_Labs_CP2102_USB_to_UART_Bridge_Controller_0001-if00-port0"; modifier = "rw"; }];
> +      description = lib.mdDoc ''
> +        A list of device nodes to which {command}`esphome` has access to.
> +        Beware that permissions are not added dynamically when a device
> +        is plugged in while the service is already running.

Agreed, char-ttyS rw seems like the correct default to me.

From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/all-hardware.nix: add reset-raspberry for USB on RPi 4
Date: Sun, 31 Oct 2021 04:28:18 +0000
Message-ID: <143885.rc739755653@nixpkgs.nixlore.dev>
In-Reply-To: <143885.patch.2140fed72679@nixpkgs.nixlore.dev>
References: <143885@nixpkgs.nixlore.dev> <143885.patch.2140fed72679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143885#discussion_r739755653
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
> @@ -104,6 +104,7 @@ in
>        "mp8859"
>  
>        # USB drivers
> +      "reset-raspberrypi"

(Assertion unverified at this point in time)

This will break the stage-1 build due to a missing kernel module for older kernel versions, or kernels not configured with 
`CONFIG_RESET_RASPBERRYPI=m`.

Furthermore I'm not sure it should be with "USB drivers" considering it's not strictly the USB driver, it's closer to *power supply drivers* and such things. These are all somewhat messy to name and define :/.

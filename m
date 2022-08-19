From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wootility: 3.5.12 -> 4.4.5
Date: Fri, 19 Aug 2022 20:03:42 +0000
Message-ID: <178119.rc950524566@nixpkgs.nixlore.dev>
In-Reply-To: <178119.patch.acc483da207d@nixpkgs.nixlore.dev>
References: <178119@nixpkgs.nixlore.dev> <178119.patch.acc483da207d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178119#discussion_r950524566
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
> @@ -1,12 +1,51 @@
> [...]
> +      # Wooting Two
> +      SUBSYSTEM=="usb", ENV{PRODUCT}=="3eb/ff02/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@03eb:ff02"
> +
> +      # Wooting Two Lekker Edition
> +      SUBSYSTEM=="usb", ENV{PRODUCT}=="31e3/1210/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@31e3:1210"
> +
> +      # Wooting Two HE
> +      SUBSYSTEM=="usb", ENV{PRODUCT}=="31e3/1220/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@31e3:1220"

This list seems to be outdated (just like [the official docs](https://help.wooting.io/en/article/guide-configuring-xinput-support-for-linux-69m32u)). For example, the 60HE is missing. It should be possible to construct the missing pieces with the identifiers from [here](https://help.wooting.io/en/article/wootility-configuring-device-access-for-wootility-under-linux-udev-rules-r6lb2o).

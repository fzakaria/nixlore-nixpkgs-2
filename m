From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Handover between the systemds directly
Date: Tue, 05 Apr 2022 01:34:41 +0000
Message-ID: <167168.rc842262676@nixpkgs.nixlore.dev>
In-Reply-To: <167168.rc841894434@nixpkgs.nixlore.dev>
References: <167168@nixpkgs.nixlore.dev> <167168.rc841894434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167168#discussion_r842262676
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -412,6 +412,60 @@ in {
> [...]
> +          set -uo pipefail
> +          export PATH="/bin:${cfg.package.util-linux}/bin"
> +
> +          # Figure out what closure to boot
> +          closure=
> +          for o in $(< /proc/cmdline); do
> +              case $o in
> +                  init=*)

Yea, I'd like for the `init=` cmdline parameter to work correctly... Could we have `init=/run/current-system/systemd/lib/systemd/systemd` somehow?

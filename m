From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: allow udev-trigger to run on lxd containers with nesting
Date: Fri, 22 Sep 2023 15:39:46 +0000
Message-ID: <255116.rc1334546479@nixpkgs.nixlore.dev>
In-Reply-To: <255116.patch.8565cd862a61@nixpkgs.nixlore.dev>
References: <255116@nixpkgs.nixlore.dev> <255116.patch.8565cd862a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255116#discussion_r1334546479
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -52,7 +52,7 @@ let
>        "systemd-udevd-kernel.socket"
>        "systemd-udevd.service"
>        "systemd-udev-settle.service"
> -      ] ++ (optional (!config.boot.isContainer) "systemd-udev-trigger.service") ++ [
> +      ] ++ (optional (!config.boot.isContainer || config.virtualisation.lxc.nestedContainer) "systemd-udev-trigger.service") ++ [

would this also apply to privleged containers or do they not have this problem?

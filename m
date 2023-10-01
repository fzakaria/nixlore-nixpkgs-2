From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Sun, 01 Oct 2023 23:00:57 +0000
Message-ID: <258345.rc1342199624@nixpkgs.nixlore.dev>
In-Reply-To: <258345.patch.28ab2b278d78@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev> <258345.patch.28ab2b278d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#discussion_r1342199624
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -59,8 +59,12 @@ let
> [...]
> 
> -      # When wait-online.anyInterface is enabled, RequiredForOnline really
> -      # means "sufficient for online", so we can enable it.
> +      # When wait-online.anyInterface is enabled (which it is by default due to
> +      # systemd no longer considering "all interfaces not required for online"
> +      # to be sufficient for being online
> +      # <https://github.com/systemd/systemd/issues/29388>), RequiredForOnline
> +      # really means "sufficient for online", so we can enable it.

I thought the idea was that we should *remove* `RequiredForOnline=no` and instead just leave it unconfigured and let `--any` handle this?

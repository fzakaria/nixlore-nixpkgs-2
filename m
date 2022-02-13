From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (k)vdo: init
Date: Sun, 13 Feb 2022 16:54:54 +0000
Message-ID: <154981.rc805386565@nixpkgs.nixlore.dev>
In-Reply-To: <154981.rc805349857@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev> <154981.rc805349857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981#discussion_r805386565
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -7,17 +7,18 @@ in {
>    options.services.lvm = {
>      package = mkOption {
>        type = types.package;
> -      default = if cfg.dmeventd.enable then pkgs.lvm2_dmeventd else pkgs.lvm2;

Good question. I don't think so. `lvm2_dmeventd` is only referenced by the `dmraid` package and in this line, AFAICT.

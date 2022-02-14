From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (k)vdo: init
Date: Mon, 14 Feb 2022 15:54:38 +0000
Message-ID: <154981.rc805986926@nixpkgs.nixlore.dev>
In-Reply-To: <154981.rc805349857@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev> <154981.rc805349857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981#discussion_r805986926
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

It shouldn't be, that's what line 44 does. It's in `(mkIf cfg.dmeventd.enable { […] }`. Then line 89 sets the lvm2_vdo package when vdo is enabled. I think (and hope) I have all the priorities in order here, but vdo (999) should override mkDefault, should override mkOptionDefault.

We use dmeventd to automatically (try to) grow thinpools, once they become too full. I guess I could try to put that into a nixos test.

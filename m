From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 18 Jun 2023 13:45:01 +0000
Message-ID: <238331.rc1233301161@nixpkgs.nixlore.dev>
In-Reply-To: <238331.r1485078058@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.r1485078058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1233301161
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -73,3 +73,5 @@
>    ./common/auto-format-root-device.nix ];` When you use the systemd initrd, you
>    can automatically format the root device by setting
>    `virtualisation.fileSystems."/".autoFormat = true;`.
> +
> +- All functions have been removed from `{build,host,target}Platform` attrsets in order to ensure that equality behaves predictably on them.  If you were using `.canExecute`, `.emulatorAvailable`, or `.emulator` you will need to update your code to use `lib.systems.{canExecute,emulator,emulatorAvailable}` instead.

The errors were nice in that they show were which argument needs to go before and after, maybe we should do so here, too?

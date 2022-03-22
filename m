From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Tue, 22 Mar 2022 10:34:02 +0000
Message-ID: <164943.rc832017207@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc831188924@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc831188924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r832017207
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd.nix b/nixos/tests/systemd-initrd.nix
> @@ -0,0 +1,24 @@
> +import ./make-test-python.nix ({ lib, pkgs, ... }: {
> +  name = "systemd-initrd";
> +
> +  machine = { pkgs, ... }: {
> +    boot.initrd.systemd.enable = true;
> +    fileSystems = lib.mkVMOverride {
> +      "/".autoResize = true;

It is not. Currently, stage 1 doesn't have an implementation of auto resizing and formatting. The things we have that do this (like qemu-vm or sd-image) have their own special code for it. In fact, before this PR, setting `fileSystems."/".autoResize = true;` would result in errors because the code we have generating systemd units for resizing didn't handle "/" gracefully.

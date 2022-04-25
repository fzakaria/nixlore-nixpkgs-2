From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Fixup most filesystem tasks
Date: Mon, 25 Apr 2022 22:02:23 +0000
Message-ID: <169047.rc858061614@nixpkgs.nixlore.dev>
In-Reply-To: <169047.rc851778948@nixpkgs.nixlore.dev>
References: <169047@nixpkgs.nixlore.dev> <169047.rc851778948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169047#discussion_r858061614
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/bcache.nix b/nixos/modules/tasks/bcache.nix
> @@ -1,13 +1,23 @@
> -{ pkgs, ... }:
> +{ config, lib, pkgs, ... }:
>  
>  {
> +  options.boot.initrd.services.bcache.enable = (lib.mkEnableOption "bcache support in the initrd") // {

The note has been edited, and a reference to this discussion has been added.

I'll land the PR now :)

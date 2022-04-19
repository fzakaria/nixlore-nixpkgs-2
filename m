From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Fixup most filesystem tasks
Date: Tue, 19 Apr 2022 08:39:14 +0000
Message-ID: <169047.rc852760652@nixpkgs.nixlore.dev>
In-Reply-To: <169047.rc851778948@nixpkgs.nixlore.dev>
References: <169047@nixpkgs.nixlore.dev> <169047.rc851778948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169047#discussion_r852760652
X-GitHub-Login: dasJ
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

The reason I wanted to add it into this change was that for beta testers, people will have to manually touch their config anyway and will be instructed on what to do with a (WIP) Discourse post that can already inform them about these changes. When the new stage 1 becomes the default, we will print warnings anyway because we are not 100% compatible (see hibernation as another example) so this new behaviour can be added as well.

Sidenote, I don't think it's too relevant for bcache because I don't think a lot of people use this old technology.

From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Fixup most filesystem tasks
Date: Tue, 19 Apr 2022 03:06:53 +0000
Message-ID: <169047.rc852555828@nixpkgs.nixlore.dev>
In-Reply-To: <169047.rc851778948@nixpkgs.nixlore.dev>
References: <169047@nixpkgs.nixlore.dev> <169047.rc851778948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169047#discussion_r852555828
X-GitHub-Login: ElvishJerricco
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

@lovesegfault Yes, I suppose "zero-churn" wasn't exactly what I wanted to say. Eval errors due to the change are acceptable. Changes in behavior that come with no warning or error, which can cause stage 1 to fail, are unacceptable if systemd-stage-1 is to become default. We cannot detect at eval time if bcache, LVM, or mdraid are necessary for stage 1, so we cannot issue appropriate warnings/errors if users were relying on the fact that the traditional initrd provided those by default.

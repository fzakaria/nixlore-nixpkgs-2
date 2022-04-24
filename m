From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Fixup most filesystem tasks
Date: Sun, 24 Apr 2022 14:31:01 +0000
Message-ID: <169047.rc857135238@nixpkgs.nixlore.dev>
In-Reply-To: <169047.rc851778948@nixpkgs.nixlore.dev>
References: <169047@nixpkgs.nixlore.dev> <169047.rc851778948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169047#discussion_r857135238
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

re bcache. The linked Wikipedia article states:
> Overstreet has since been developing the [file system](https://en.wikipedia.org/wiki/File_system) [bcachefs](https://en.wikipedia.org/wiki/Bcachefs), based on ideas first developed in bcache that he said began "evolving ... into a full blown, general-purpose [POSIX](https://en.wikipedia.org/wiki/POSIX) filesystem".[[11]](https://en.wikipedia.org/wiki/Bcache#cite_note-11) He describes bcache as a "prototype" for the ideas that became bcachefs and intends bcachefs to replace bcache.[[12]](https://en.wikipedia.org/wiki/Bcache#cite_note-12)

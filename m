From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Fixup most filesystem tasks
Date: Sun, 17 Apr 2022 16:43:15 +0000
Message-ID: <169047.rc851778948@nixpkgs.nixlore.dev>
In-Reply-To: <169047.patch.160fb93fdc41@nixpkgs.nixlore.dev>
References: <169047@nixpkgs.nixlore.dev> <169047.patch.160fb93fdc41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169047#discussion_r851778948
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

I'm not sure how to feel about defaulting this to false. Same with lvm and mdraid. In my view, if we want systemd-stage1 to be the default some day, then it *must* be a zero-churn solution with failed assertions for anything that can't be zero-churn. So anything that users may have implicitly relied on in the old initrd that we can't detect at eval time, I feel like we *have* to include them by default. I like being able to disable things we don't need though.

Maybe we can solve this with a `boot.initrd.systemd.compatibility` option that's enabled by default to include things like bcache, lvm, and mdraid? If systemd-stage1 ever becomes default, we can put a deprecation warning on it for an extended period of time before finally turning it off by default.

From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dduper: init at v0.04
Date: Sun, 16 May 2021 07:29:39 +0000
Message-ID: <123089.rc633055514@nixpkgs.nixlore.dev>
In-Reply-To: <123089.patch.ec2c8dfc2bd0@nixpkgs.nixlore.dev>
References: <123089@nixpkgs.nixlore.dev> <123089.patch.ec2c8dfc2bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123089#discussion_r633055514
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchFromGitHub, btrfs-progs, python3 }:
> +
> +let
> +  btrfsProgsPatched = btrfs-progs.overrideAttrs (oldAttrs: {
> +    version = "5.9";
> +    patches =
> +      [ ./0001-Print-csum-for-a-given-file-on-stdout.patch

can you fetch this patch with fetchpatch?
Or alternatively, explain in a comment how you obtained it?

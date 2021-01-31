From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dduper: init at 0.04
Date: Sun, 31 Jan 2021 18:00:38 +0000
Message-ID: <110393.rc567461518@nixpkgs.nixlore.dev>
In-Reply-To: <110393.rc562271988@nixpkgs.nixlore.dev>
References: <110393@nixpkgs.nixlore.dev> <110393.rc562271988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110393#discussion_r567461518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
> @@ -0,0 +1,63 @@
> +{ stdenv, fetchFromGitHub, python3Packages, btrfs-progs }:
> +
> +let
> +  our-btrfs-progs = btrfs-progs.override {
> +    patches = [ patch ];

Having to many options which are not strictly required make the package more complex. I think overwrite is a good option here.

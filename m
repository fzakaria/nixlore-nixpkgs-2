From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calamares: fix python modules
Date: Mon, 08 Mar 2021 08:05:46 +0000
Message-ID: <115344.rc589232763@nixpkgs.nixlore.dev>
In-Reply-To: <115344.rc589231546@nixpkgs.nixlore.dev>
References: <115344@nixpkgs.nixlore.dev> <115344.rc589231546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115344#discussion_r589232763
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/partition-manager.nix b/nixos/modules/programs/partition-manager.nix
> @@ -0,0 +1,19 @@
> +{ config, lib, pkgs, ... }:

That's from the PR https://github.com/NixOS/nixpkgs/pull/114016, which is required to make calamares build and is therefore included in this PR. The issue is that part of kpmcore is now a daemon called through DBus, so it needs a module to register it on the bus. (grrr)

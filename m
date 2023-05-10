From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 10:30:49 +0000
Message-ID: <230832.rc1189706820@nixpkgs.nixlore.dev>
In-Reply-To: <230832.rc1189681984@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.rc1189681984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1189706820
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
> @@ -1,22 +1,36 @@
> -{ lib, stdenv, writeScript, callPackage, buildFHSEnv, unwrapped ? callPackage ./runtime.nix {} }:
> -
> +{ lib, stdenv, runCommand, writeScript, callPackage, buildFHSEnv, bubblewrap, unwrapped ? callPackage ./runtime.nix {} }:

sorry, removed now.

also i've added `unsharePid = false` as it seems after all that houdini process does try to search for hserver process from time to time. And hserver process is supposed to be a single one per machine, so it may live in another pid namespace if started with another instance of houdini

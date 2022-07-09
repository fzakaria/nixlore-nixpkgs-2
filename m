From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: add nixos test
Date: Sat, 09 Jul 2022 15:43:02 +0000
Message-ID: <180796.rc917280830@nixpkgs.nixlore.dev>
In-Reply-To: <180796.rc917276343@nixpkgs.nixlore.dev>
References: <180796@nixpkgs.nixlore.dev> <180796.rc917276343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180796#discussion_r917280830
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
> @@ -1,5 +1,14 @@
> -import ./make-test-python.nix ({ pkgs, firefoxPackage, ... }: {
> -  name = "firefox";
> +import ./make-test-python.nix ({ pkgs, firefoxPackage, ... }:
> +let firefoxPackage' = firefoxPackage.override (args: {
> +      extraPrefsFiles = (args.extraPrefsFiles or []) ++ [

Only the wrapper, not the software itself. So this will finish pretty much instantly.

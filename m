From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: add nixos test
Date: Sat, 09 Jul 2022 14:53:26 +0000
Message-ID: <180796.rc917276343@nixpkgs.nixlore.dev>
In-Reply-To: <180796.patch.478940e2c7cf@nixpkgs.nixlore.dev>
References: <180796@nixpkgs.nixlore.dev> <180796.patch.478940e2c7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180796#discussion_r917276343
X-GitHub-Login: Mindavi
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

Ouch, does this rebuild firefox? 😅

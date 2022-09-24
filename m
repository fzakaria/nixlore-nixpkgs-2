From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glasstty-ttf: init at 2018-08-07
Date: Sat, 24 Sep 2022 16:42:33 +0000
Message-ID: <192787.rc979272658@nixpkgs.nixlore.dev>
In-Reply-To: <192787.patch.07030cd3c586@nixpkgs.nixlore.dev>
References: <192787@nixpkgs.nixlore.dev> <192787.patch.07030cd3c586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192787#discussion_r979272658
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/glasstty-ttf/default.nix b/pkgs/data/fonts/glasstty-ttf/default.nix
> @@ -0,0 +1,19 @@
> +{ runCommand, fetchurl, lib }:
> +runCommand "glasstty-ttf" {
> +  src = fetchurl {
> +    meta = with lib; {

The meta should be attached to the runCommand, not the src.  Try `glasstty-tty.meta` in `nix repl` to check it's right.

Or, even better, you could just use `fetchurl`'s `postFetch` option to move the file into place.  Remember to update your hash if you do.

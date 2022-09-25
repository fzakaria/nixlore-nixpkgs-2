From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glasstty-ttf: init at 2018-08-07
Date: Sun, 25 Sep 2022 14:15:44 +0000
Message-ID: <192787.rc979412946@nixpkgs.nixlore.dev>
In-Reply-To: <192787.rc979272658@nixpkgs.nixlore.dev>
References: <192787@nixpkgs.nixlore.dev> <192787.rc979272658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192787#discussion_r979412946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/glasstty-ttf/default.nix b/pkgs/data/fonts/glasstty-ttf/default.nix
> @@ -0,0 +1,19 @@
> +{ runCommand, fetchurl, lib }:
> +runCommand "glasstty-ttf" {
> +  src = fetchurl {
> +    meta = with lib; {

> as it's possible to accidentally mutate the data

This can only happen if you change the postFetch and since we are just copying files from A to B this can't "accidentally" happen and the extra runCommand derivation is not justified like always when only files Are copied from src to $out.

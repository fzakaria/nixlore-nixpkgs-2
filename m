From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: add darwin pkgs
Date: Mon, 30 Oct 2023 08:19:44 +0000
Message-ID: <248090.rc1375828970@nixpkgs.nixlore.dev>
In-Reply-To: <248090.rc1375326404@nixpkgs.nixlore.dev>
References: <248090@nixpkgs.nixlore.dev> <248090.rc1375326404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248090#discussion_r1375828970
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/linux.nix b/pkgs/applications/misc/logseq/linux.nix
> @@ -0,0 +1,67 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, appimageTools
> +, makeWrapper
> +  # graphs will not sync without matching upstream's major electron version
> +, electron_24

from `nixpkgs` point of view electron_24 is marked as insecure due to it's EOL here are your options ( in no particular order )

 - you can try to see if it works with electron_25.
 -  wait for next release, 
 - cherry-pick enough patches from master to get it working with electron 26,
 - package unreleased commit, by marking version as "unstable" ( see contribution guidelines for more )

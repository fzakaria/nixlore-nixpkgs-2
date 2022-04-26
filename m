From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: pick up new commit to fix compilation
Date: Tue, 26 Apr 2022 15:39:42 +0000
Message-ID: <170157.rc858873989@nixpkgs.nixlore.dev>
In-Reply-To: <170157.patch.725c990db09b@nixpkgs.nixlore.dev>
References: <170157@nixpkgs.nixlore.dev> <170157.patch.725c990db09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170157#discussion_r858873989
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
> @@ -5,13 +5,15 @@
>  
>  mkDerivation rec {
>    pname = "barrier";
> -  version = "2.4.0";
> +  version = "2.4.0-4b12265ae5d";

This should be `unstable-YYYY-MM-DD` for unstable versions.

I would, however prefer if we continued using 2.4.0 and just applied the fix as a patch by `fetchpatch`ing <https://github.com/debauchee/barrier/commit/4b12265ae5d324b942698a3177e1d8b1749414d7.patch> (which applies fine).

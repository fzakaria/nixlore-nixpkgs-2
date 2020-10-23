From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Fri, 23 Oct 2020 03:01:56 +0000
Message-ID: <90430.rc510567499@nixpkgs.nixlore.dev>
In-Reply-To: <90430.rc510530674@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.rc510530674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r510567499
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
> @@ -27,6 +36,13 @@ stdenv.mkDerivation rec {
>      "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
>    ];
>  
> +  outputs = [ "out" ] ++ lib.optional pythonSupport "python";

A quick `rg -F '.python;'` gives a few results in `pkgs/top-level/python-packages.nix`.
I copied this from an older PR #22774 opened for Byobu and changed it from `.py` to `.python`.

There is no instance of `.pythonLibrary`in the entirety of nixpkgs.

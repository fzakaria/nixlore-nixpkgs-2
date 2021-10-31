From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-option: init at 1.0
Date: Sun, 31 Oct 2021 18:19:06 +0000
Message-ID: <143999.rc739858348@nixpkgs.nixlore.dev>
In-Reply-To: <143999.rc739837888@nixpkgs.nixlore.dev>
References: <143999@nixpkgs.nixlore.dev> <143999.rc739837888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143999#discussion_r739858348
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/options/options b/pkgs/tools/nix/options/options
> @@ -0,0 +1,81 @@
> +#!/usr/bin/env bash
> +
> +TEMPFILE=`mktemp`.nix
> +
> +echo '
> +let
> +    flake-compat = builtins.fetchTarball {
> +        url = "https://github.com/edolstra/flake-compat/archive/master.tar.gz";

And it wouldn't block the evaluator. A fixed-output derivation produces a Nixlang value orders of magnitude faster than actual fetching.

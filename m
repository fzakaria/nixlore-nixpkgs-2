From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: Update and use cmake to build mod_tile.so and renderd
Date: Wed, 15 Mar 2023 21:34:54 +0000
Message-ID: <221357.rc1137797737@nixpkgs.nixlore.dev>
In-Reply-To: <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
References: <221357@nixpkgs.nixlore.dev> <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221357#discussion_r1137797737
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -1,77 +1,66 @@
> [...]
> -, proj
> -, sqlite
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "mod_tile";
> -  version = "unstable-2017-01-08";
> +  version = "0.6.1-master";

For unreleased packages `nixpkgs` usually uses `unstable-YYYY-MM-DD` format to expose to users material package changes. `master` is a bit non-descriptive. I personally like `0.6.1+unstable=YYYY-MM-DD` format where it's clear which base version we trail and when was the last time snapshot was done.

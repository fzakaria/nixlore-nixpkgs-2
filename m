From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Mon, 26 Jun 2023 07:11:12 +0000
Message-ID: <238357.rc1241725530@nixpkgs.nixlore.dev>
In-Reply-To: <238357.rc1240912022@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev> <238357.rc1240912022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#discussion_r1241725530
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
> @@ -1,9 +1,13 @@
>  { lib
>  , newScope
> +, make-minimal-bootstrap-sources
>  }:
>  
>  lib.makeScope newScope (self: with self; {
> -  inherit (import ./bootstrap-sources.nix) version hex0-seed src;
> +  inherit (import ./bootstrap-sources.nix { inherit make-minimal-bootstrap-sources; })

52edaab39be9

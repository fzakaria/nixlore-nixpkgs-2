From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datefudge: work correctly even if GNU date is not in PATH
Date: Sun, 10 Jan 2021 19:27:45 +0000
Message-ID: <94045.rc554611615@nixpkgs.nixlore.dev>
In-Reply-To: <94045.rc546395833@nixpkgs.nixlore.dev>
References: <94045@nixpkgs.nixlore.dev> <94045.rc546395833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94045#discussion_r554611615
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/datefudge/default.nix b/pkgs/tools/system/datefudge/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchgit, fetchpatch }:
> +{ stdenv, lib, fetchgit, fetchpatch, makeWrapper, coreutils ? null }:

On build system -- yes, coreutils is part of stdenv. On host system -- not necessary.

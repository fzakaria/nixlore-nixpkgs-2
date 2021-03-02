From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.1.0 -> 4.2.0
Date: Tue, 02 Mar 2021 01:19:55 +0000
Message-ID: <114196.rc585176441@nixpkgs.nixlore.dev>
In-Reply-To: <114196.rc585165083@nixpkgs.nixlore.dev>
References: <114196@nixpkgs.nixlore.dev> <114196.rc585165083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114196#discussion_r585176441
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -1,21 +1,12 @@
> [...]
> -, pkg-config
> -, cmake
> -
> -, zlib
> -, libjpeg
> -, xz
> -}:
> +{ lib, stdenv, fetchurl, cmake, pkg-config, libdeflate, libjpeg, xz, zlib }:

I undid this change because it reduces the diff in this PR, but having args on one line is not better for review since GitHub displays line edits well (highlighting the changed part), and has no meaningful impact on merges since conflicts are rare and are not likely caused just by the changed args. The formatting of the args affects readability, and for me (and I think in general) one arg per line makes it worse by drawing attention from the important parts of the definition to the trivial (and duplicated in its body).

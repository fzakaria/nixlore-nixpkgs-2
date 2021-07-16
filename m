From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: drop v8 input
Date: Fri, 16 Jul 2021 16:56:02 +0000
Message-ID: <130382.rc671398821@nixpkgs.nixlore.dev>
In-Reply-To: <130382.patch.f299d8b494dc@nixpkgs.nixlore.dev>
References: <130382@nixpkgs.nixlore.dev> <130382.patch.f299d8b494dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130382#discussion_r671398821
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rq/default.nix b/pkgs/development/tools/rq/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchFromGitHub, rustPlatform, libiconv, llvmPackages, v8 }:
> +{ stdenv, lib, fetchFromGitHub, rustPlatform, libiconv }:

You can drop `libiconv` too, it's not needed for build anymore.

Note, you need to drop the `inherit (darwin) libiconv;` line for `rq` in `pkgs/top-level/all-packages.nix` too ...

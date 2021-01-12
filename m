From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbb: 2019_U9 -> 2021.1.1
Date: Tue, 12 Jan 2021 13:16:24 +0000
Message-ID: <109113.rc555761570@nixpkgs.nixlore.dev>
In-Reply-To: <109113.patch.349fca7a6314@nixpkgs.nixlore.dev>
References: <109113@nixpkgs.nixlore.dev> <109113.patch.349fca7a6314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109113#discussion_r555761570
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,36 +1,26 @@
> -{ stdenv, fetchFromGitHub, fixDarwinDylibNames, compiler ? if stdenv.cc.isClang then "clang" else null, stdver ? null }:

I don't think specifying a compiler is needed anymore.
Otherwise using `overrideAttrs` to set cmakeFlags should be easy enough. same for setting the c++ standard.

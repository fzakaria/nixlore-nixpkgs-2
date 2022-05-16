From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscriptenStdenv: create writable cache directory
Date: Mon, 16 May 2022 13:01:15 +0000
Message-ID: <172207.rc873698148@nixpkgs.nixlore.dev>
In-Reply-To: <172207.rc873266911@nixpkgs.nixlore.dev>
References: <172207@nixpkgs.nixlore.dev> <172207.rc873266911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172207#discussion_r873698148
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/em-modules/generic/default.nix b/pkgs/development/em-modules/generic/default.nix
> @@ -1,4 +1,4 @@
> -{ pkgs, lib, emscripten, python2 }:
> +{ pkgs, lib, emscripten, python }:

That's a good question @Artturin. `git blame` places the use of python2 with 41faf39, which says that it also hasn't been tested with python3 yet. Given that `emscripten` has required python3 [for a while](https://github.com/emscripten-core/emscripten/issues/7198), I figured it'd be a reasonable time to update this too. Happy to switch it back to make the PR more conservative, but I'm also not sure what role python2 would play anymore in this stdenv.

From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: build and package web UI and docs
Date: Mon, 03 Oct 2022 18:41:59 +0000
Message-ID: <194238.rc986110099@nixpkgs.nixlore.dev>
In-Reply-To: <194238.rc985953119@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev> <194238.rc985953119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238#discussion_r986110099
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -1,5 +1,11 @@
> -{ lib, buildGoModule, fetchFromGitHub }:
> +{ pkgs, lib, nodejs, stdenv, buildGoModule, fetchFromGitHub }:

> This is exactly how all other packages in nixpkgs that import `node-composition.nix` do it, as far as I could find.

It doesn't look like they use anything from `pkgs` directly, they only use them to import `node-composition.nix` -- if they are doing that, then that should be changed. (Which packages do that?)

To clarify: you use `pkgs` in `nativeBuildInputs` -- you should import those separately, at least.

> And node-composition.nix needs pkgs... I could change that, but it specifically says "Do not edit!". :)

My bad! Yes, keep it, but only for that :)

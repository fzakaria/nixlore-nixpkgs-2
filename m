From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Fri, 23 Oct 2020 00:21:57 +0000
Message-ID: <90430.rc510530433@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r510530433
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
> @@ -1,4 +1,6 @@
> -{ fetchurl, stdenv, slang, popt }:
> +{ lib, fetchurl, stdenv, slang, popt
> +, python ? null, pythonSupport ? false

defaulting `python` to null seems dangerous to me, as if I override to set `pythonSupport` to true I'll get confusing error messages without passing it. Having `python` in here but only conditionally used seems like it'd be fine to me.

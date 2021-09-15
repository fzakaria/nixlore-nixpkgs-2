From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.44.1 -> 0.45.1 and added aarch64 support
Date: Wed, 15 Sep 2021 16:38:55 +0000
Message-ID: <137703.rc709361822@nixpkgs.nixlore.dev>
In-Reply-To: <137703.rc709202638@nixpkgs.nixlore.dev>
References: <137703@nixpkgs.nixlore.dev> <137703.rc709202638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137703#discussion_r709361822
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,20 +1,26 @@
> -{ lib, stdenv, fetchurl, ffmpeg, ffmpegSupport ? true, makeWrapper, nixosTests }:
> +{ lib, stdenv, pkgs, fetchurl, ffmpeg, ffmpegSupport ? true, makeWrapper, nixosTests }:

The derivation works even without importing `system`, I can simply access it, I don't know the reason, I'm trying to learn.
Why `lib` is not ok?

Would be correct this?
```nix
{ stdenv, lib, fetchurl, ffmpeg, ffmpegSupport ? true, makeWrapper, nixosTests }:
```

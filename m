From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 1.2 -> 2023-03-20
Date: Thu, 23 Mar 2023 12:16:01 +0000
Message-ID: <222710.rc1146095794@nixpkgs.nixlore.dev>
In-Reply-To: <222710.patch.b5519d6089ea@nixpkgs.nixlore.dev>
References: <222710@nixpkgs.nixlore.dev> <222710.patch.b5519d6089ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222710#discussion_r1146095794
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -1,34 +1,68 @@
> -{ lib, stdenv, fetchFromGitHub
> -, pkg-config, which, qmake, wrapQtAppsHook
> -, qtmultimedia, frei0r, opencolorio_1, ffmpeg-full, CoreFoundation }:
> +{
> +  lib,
> +  stdenv,

I like giving each dependency its own line.

The convention to start each line with `, ` is much more common, do you have a strong reason to deviate from that here?

(`find . -name default.nix | while read line ; do head -2 $line | tail -1; done | grep "^  " | wc -l` is 289 while `find . -name default.nix | while read line ; do head -2 $line | tail -1; done | grep "^, " | wc -l` is 12885 ;) )

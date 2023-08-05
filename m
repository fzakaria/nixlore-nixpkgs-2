From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: 15.0.1 -> 20.0.0, enable javaFX and webkit
Date: Sat, 05 Aug 2023 22:21:13 +0000
Message-ID: <239254.rc1285129420@nixpkgs.nixlore.dev>
In-Reply-To: <239254.rc1285107539@nixpkgs.nixlore.dev>
References: <239254@nixpkgs.nixlore.dev> <239254.rc1285107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239254#discussion_r1285129420
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenic-view/default.nix b/pkgs/development/tools/scenic-view/default.nix
> @@ -1,5 +1,10 @@
> -{ lib, stdenv, fetchFromGitHub, jdk, gradle_7, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper }:
> +{ lib, stdenv, fetchFromGitHub, openjdk, openjfx, gradle_7, makeDesktopItem, perl, writeText, makeWrapper }:
>  let
> +  jdk = openjdk.override (lib.optionalAttrs stdenv.isLinux {
> +    enableJavaFX = true;
> +    openjfx = openjfx.override { withWebKit = true; };
> +  });
> +

I was kind of hoping that there's just a rule that applies so I won't have to think about that in the future ;) I'll do some more research/discussing if I think about changing it back.

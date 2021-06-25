From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: fix static linking
Date: Fri, 25 Jun 2021 17:54:40 +0000
Message-ID: <109112.rc658941823@nixpkgs.nixlore.dev>
In-Reply-To: <109112.rc658940917@nixpkgs.nixlore.dev>
References: <109112@nixpkgs.nixlore.dev> <109112.rc658940917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109112#discussion_r658941823
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -55,6 +56,13 @@ stdenv.mkDerivation rec {
> [...]
>    prePatch = ''
>      sed -i 's,#include <sys/poll.h>,#include <poll.h>\n#include <limits.h>,' audisp/audispd.c
> +  ''
> +  # According to https://stackoverflow.com/questions/13089166
> +  # --whole-archive linker flag is required to be sure that linker
> +  # correctly chooses strong version of symbol regardless of order of
> +  # object files at command line.
> +  + stdenv.lib.optionalString stdenv.targetPlatform.isStatic ''

Ah, done in 0034539abab37c4cfbc281a084cf111a16e8a21d thanks @malbarbo! Just need to backport to 21.05.

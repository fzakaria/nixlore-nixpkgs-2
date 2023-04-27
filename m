From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Thu, 27 Apr 2023 10:29:15 +0000
Message-ID: <228374.rc1178957343@nixpkgs.nixlore.dev>
In-Reply-To: <228374.rc1178954348@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev> <228374.rc1178954348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#discussion_r1178957343
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -50,6 +50,7 @@ rec {
>          else if final.isFreeBSD             then "fblibc"
>          else if final.isNetBSD              then "nblibc"
>          else if final.isAvr                 then "avrlibc"
> +        else if final.isGhcjs               then null

Did you look at it in the context of its commit, 9fa63d3756cc83e14c6ceac9d80e4bfd036a593f?  The commit removes special handling of GHCJS in `libcCrossChooser` so it can be used by other `libc = null` targets as well, and this is part of that refactoring.

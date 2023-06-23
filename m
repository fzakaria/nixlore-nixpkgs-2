From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrcpy: 2.0 -> 2.1
Date: Fri, 23 Jun 2023 04:54:54 +0000
Message-ID: <239217.rc1239319034@nixpkgs.nixlore.dev>
In-Reply-To: <239217.rc1239054767@nixpkgs.nixlore.dev>
References: <239217@nixpkgs.nixlore.dev> <239217.rc1239054767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239217#discussion_r1239319034
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -31,24 +31,15 @@ stdenv.mkDerivation rec {
> [...]
>    # postPatch:
> -  #   screen.c: When run without a hardware accelerator, this allows the command to continue working rather than failing unexpectedly.
> +  #   display.c: When run without a hardware accelerator, this allows the command to continue working rather than failing unexpectedly.
>    #   This can happen when running on non-NixOS because then scrcpy seems to have a hard time using the host OpenGL-supporting hardware.
>    #   It would be better to fix the OpenGL problem, but that seems much more intrusive.
>    postPatch = ''
> -    substituteInPlace app/src/screen.c \
> +    substituteInPlace app/src/display.c \

I did end up talking about it to rom1v while doing this update and their opinion is that the software renderer should basically never be necessary.

> From https://github.com/Genymobile/scrcpy/issues/4105#issuecomment-1602765420
> > In scrcpy, it is not enabled, because if you get software rendering something is very wrong, and you should fix your configuration. Moreover, it seems it causes issues: [reddit.com/r/scrcpy/comments/14ezvex/my_screen_is_cut_when_running_scrcpy](https://www.reddit.com/r/scrcpy/comments/14ezvex/my_screen_is_cut_when_running_scrcpy/)

IME the patch does cause bugs, as can be seen [here](https://github.com/NixOS/nixpkgs/issues/230378)

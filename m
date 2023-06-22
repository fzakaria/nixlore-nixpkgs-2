From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrcpy: 2.0 -> 2.1
Date: Thu, 22 Jun 2023 21:38:32 +0000
Message-ID: <239217.rc1239054767@nixpkgs.nixlore.dev>
In-Reply-To: <239217.patch.65dc76518a84@nixpkgs.nixlore.dev>
References: <239217@nixpkgs.nixlore.dev> <239217.patch.65dc76518a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239217#discussion_r1239054767
X-GitHub-Login: SuperSandro2000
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

Can we try to upstream this?

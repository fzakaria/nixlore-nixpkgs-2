From: "disconnect3d" <disconnect3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: 2022.12.19 -> 2023.07.17
Date: Tue, 18 Jul 2023 19:48:36 +0000
Message-ID: <222046.rc1267242578@nixpkgs.nixlore.dev>
In-Reply-To: <222046.rc1189955712@nixpkgs.nixlore.dev>
References: <222046@nixpkgs.nixlore.dev> <222046.rc1189955712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222046#discussion_r1267242578
X-GitHub-Login: disconnect3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
> @@ -47,6 +50,7 @@ in stdenv.mkDerivation rec {
>      makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
>        --add-flags "-q -x $out/share/pwndbg/gdbinit.py" \
>        --prefix PATH : ${binPath} \
> +      --set LC_CTYPE "C.UTF-8" \

Hi, Pwndbg maintainer here. We don't really support MacOS well in Pwndbg (hopefully yet), so I think the lack of C.utf-8 on macOS is not an issue here @Mic92.

We should just proceed with merging this and actually further update this to the latest release from yesterday (2023.07.17).

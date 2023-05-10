From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: 2022.12.19 -> 2023.07.17
Date: Wed, 10 May 2023 14:36:55 +0000
Message-ID: <222046.rc1190008959@nixpkgs.nixlore.dev>
In-Reply-To: <222046.rc1189955712@nixpkgs.nixlore.dev>
References: <222046@nixpkgs.nixlore.dev> <222046.rc1189955712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222046#discussion_r1190008959
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
> @@ -47,6 +50,7 @@ in stdenv.mkDerivation rec {
>      makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
>        --add-flags "-q -x $out/share/pwndbg/gdbinit.py" \
>        --prefix PATH : ${binPath} \
> +      --set LC_CTYPE "C.UTF-8" \

Ok. but the error here comes from python and not from gdb, no? Maybe I don't understand the actual issue here.

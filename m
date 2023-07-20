From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: 2022.12.19 -> 2023.07.17
Date: Thu, 20 Jul 2023 13:46:06 +0000
Message-ID: <222046.rc1269487980@nixpkgs.nixlore.dev>
In-Reply-To: <222046.rc1189955712@nixpkgs.nixlore.dev>
References: <222046@nixpkgs.nixlore.dev> <222046.rc1189955712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222046#discussion_r1269487980
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
> @@ -47,6 +50,7 @@ in stdenv.mkDerivation rec {
>      makeWrapper ${gdb}/bin/gdb $out/bin/pwndbg \
>        --add-flags "-q -x $out/share/pwndbg/gdbinit.py" \
>        --prefix PATH : ${binPath} \
> +      --set LC_CTYPE "C.UTF-8" \

I will create separate PR/patch for `gdb`. It looks like Dylib libiconv is missing in `gdb` on macos.  
When i install gdb from `brew` repository it contains `libiconv` dylib. Only gdb from nixpkgs has missing libiconv.

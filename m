From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Strongswan
Date: Fri, 24 Jul 2020 16:50:27 +0000
Message-ID: <93713.rc460171498@nixpkgs.nixlore.dev>
In-Reply-To: <93713.patch.3c0f84199224@nixpkgs.nixlore.dev>
References: <93713@nixpkgs.nixlore.dev> <93713.patch.3c0f84199224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93713#discussion_r460171498
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
>      # glibc-2.26 reorganized internal includes
>      sed '1i#include <stdint.h>' -i src/libstrongswan/utils/utils/memory.h
> 
> -    substituteInPlace src/libcharon/plugins/resolve/resolve_handler.c --replace "/sbin/resolvconf" "${openresolv}/sbin/resolvconf"
> +    substituteInPlace src/libcharon/plugins/resolve/resolve_handler.c --replace "/sbin/resolvconf" "/run/current-system/sw/bin/resolvconf"

Having a NixOS specific path is probably a bad idea here.  It needs to be a path to a file, because strongswan will `stat` it before execing it, so just `resolvconf` doesn't work.

It might be better to make it a shell script that execs `resolvconf` from PATH?

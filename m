From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: 8.5.0 -> 8.6.0, bugfixes
Date: Thu, 18 Aug 2022 12:30:22 +0000
Message-ID: <187211.rc949073635@nixpkgs.nixlore.dev>
In-Reply-To: <187211.rc949042388@nixpkgs.nixlore.dev>
References: <187211@nixpkgs.nixlore.dev> <187211.rc949042388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187211#discussion_r949073635
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -133,6 +133,8 @@ stdenv.mkDerivation rec {
>      sed -i '/virnetsockettest/d' tests/meson.build
>      # delete only the first occurrence of this
>      sed -i '0,/qemuxml2argvtest/{/qemuxml2argvtest/d;}' tests/meson.build
> +  '' + optionalString isLinux ''
> +    sed -i 's,define PARTED "parted",define PARTED "${parted}/bin/parted",' src/storage/storage_backend_disk.c

Thanks, I'll check and add this. Thinking about adding a NixOS test...

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: use lld from llvm 16 to link on darwin
Date: Fri, 14 Jul 2023 03:35:17 +0000
Message-ID: <243367.rc1263255320@nixpkgs.nixlore.dev>
In-Reply-To: <243367.patch.ee4f1fe1d861@nixpkgs.nixlore.dev>
References: <243367@nixpkgs.nixlore.dev> <243367.patch.ee4f1fe1d861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243367#discussion_r1263255320
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -67,6 +68,10 @@ stdenv.mkDerivation rec {
>      "config.bin.lib=${configSharedStatic enableShared enableStatic}"
>      "config.cc.poptions+=-I${lib.getDev libpkgconf}/include/pkgconf"
>      "config.build2.libpkgconf=true"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # The default "ar" from darwin.cctools-llvm produces an archive on which
> +    # the linker chokes. I'm not sure why.
> +    "config.bin.ar=${darwin.cctools-port}/bin/ar"

If we go this route, the setup hook also needs to set `config.bin.ar` to the cctools `ar`. Otherwise, users of build2 will encounter the same linker errors.

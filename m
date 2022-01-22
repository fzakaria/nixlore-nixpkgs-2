From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix library patching and use proot to enable cnsetuputil2
Date: Sat, 22 Jan 2022 01:13:04 +0000
Message-ID: <156090.rc790082283@nixpkgs.nixlore.dev>
In-Reply-To: <156090.rc789991846@nixpkgs.nixlore.dev>
References: <156090@nixpkgs.nixlore.dev> <156090.rc789991846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156090#discussion_r790082283
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/canon/default.nix b/pkgs/misc/cups/drivers/canon/default.nix
> @@ -123,27 +133,44 @@ stdenv.mkDerivation {
> [...]
>        ln -sf libcanon_slimufr2.so.1.0.0 libcanon_slimufr2.so
>        ln -sf libcanon_slimufr2.so.1.0.0 libcanon_slimufr2.so.1
>        ln -sf libufr2filterr.so.1.0.0 libufr2filterr.so
>        ln -sf libufr2filterr.so.1.0.0 libufr2filterr.so.1
> +
> +      patchelf --set-rpath "$(cat ${i686_NIX_GCC}/nix-support/orig-cc)/lib:${lib.makeLibraryPath buildInputs}:${stdenv.cc.cc.lib}/lib64:${stdenv.glibc.out}/lib64:$out/lib" libcanonufr2r.so.1.0.0
> +      patchelf --set-rpath "$(cat ${i686_NIX_GCC}/nix-support/orig-cc)/lib:${lib.makeLibraryPath buildInputs}:${stdenv.cc.cc.lib}/lib64:${stdenv.glibc.out}/lib64" libcaepcmufr2.so.1.0
> +      patchelf --set-rpath "$(cat ${i686_NIX_GCC}/nix-support/orig-cc)/lib:${lib.makeLibraryPath buildInputs}:${stdenv.cc.cc.lib}/lib64:${stdenv.glibc.out}/lib64" libColorGearCufr2.so.2.0.0

You're absolutely right, it's not.  I copy-pasted this as a placeholder and forgot to update it.  I've updated the derivation to correctly patch in the 32-bit paths.

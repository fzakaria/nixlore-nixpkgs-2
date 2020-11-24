From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix broken rpath on Darwin
Date: Tue, 24 Nov 2020 18:26:23 +0000
Message-ID: <104593.rc529789865@nixpkgs.nixlore.dev>
In-Reply-To: <104593.rc529771821@nixpkgs.nixlore.dev>
References: <104593@nixpkgs.nixlore.dev> <104593.rc529771821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104593#discussion_r529789865
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -103,8 +103,11 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  # version string may have 3 elements; dynamic library naming only contains the first 2
> +  dylib_version = lib.versions.majorMinor version;
>    preFixup = lib.optionalString stdenv.isDarwin ''
> -    install_name_tool -change libgs.dylib.${version} $out/lib/libgs.dylib.${version} $out/bin/gs
> +    install_name_tool -change libgs.dylib.$dylib_version $out/lib/libgs.dylib.$dylib_version $out/bin/gs
> +    $out/bin/gs --version

I understand what you mean!

Unfortunately `postCheck` happens before `preFixup` ... my first attempt was to put it there but it was failing.

I considered not including it, but then there is a silent build failure in the future if linkage issues change. So, in light of that I figured this would be the "lesser evil".

The small consolation is that at least all of this Darwin linkage business is kept in one place, which makes it a bit neater I guess.

Any advice on how to make this cleaner while still maintaining a sanity check? If you feel it's best not to bother I can remove it I suppose.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: fix paths in *.cmake
Date: Sun, 20 Feb 2022 20:58:39 +0000
Message-ID: <161104.rc810683617@nixpkgs.nixlore.dev>
In-Reply-To: <161104.rc810682468@nixpkgs.nixlore.dev>
References: <161104@nixpkgs.nixlore.dev> <161104.rc810682468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161104#discussion_r810683617
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
> @@ -103,6 +103,15 @@ stdenv.mkDerivation rec {
>      remove-references-to -t ${stdenv.cc.cc} $lib/lib/*.so.*.*.* $out/bin/exiv2 $static/lib/*.a
>    '';
>  
> +  postFixup = ''
> +    substituteInPlace "$dev"/lib/cmake/exiv2/exiv2Config.cmake --replace \
> +      "set(_IMPORT_PREFIX \"$out\")" \
> +      "set(_IMPORT_PREFIX \"$static\")"

If you think you understand how this cmake file works, I'm certainly not against.  We'd probably need a different approach for that, maybe a diff, but that's just details.

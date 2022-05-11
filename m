From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Wed, 11 May 2022 10:44:55 +0000
Message-ID: <163279.rc870150793@nixpkgs.nixlore.dev>
In-Reply-To: <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev> <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#discussion_r870150793
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -11,21 +17,25 @@ stdenv.mkDerivation rec {
> [...]
> -  # build .so library.
> -  postPatch = lib.optionalString stdenv.hostPlatform.isStatic ''
> -    sed -i 's/lib: libxxhash.a libxxhash/lib: libxxhash.a/' Makefile
> -    sed -i '/LIBXXH) $(DESTDIR/ d' Makefile
> -  '';
> +  # Merged in https://github.com/Cyan4973/xxHash/pull/649
> +  # Should be present in next release
> +  patches = [(fetchurl {

Something like this might be cleaner in case another patch is added in the future:

```suggestion
  patches = [
    # Fix manpage path, should be present in next release
    # Merged in https://github.com/Cyan4973/xxHash/pull/649
    (fetchurl {
```

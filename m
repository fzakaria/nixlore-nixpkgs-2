From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udns: fix darwin build
Date: Fri, 12 Aug 2022 08:07:57 +0000
Message-ID: <186216.rc944216858@nixpkgs.nixlore.dev>
In-Reply-To: <186216.patch.822a9fd0e8d7@nixpkgs.nixlore.dev>
References: <186216@nixpkgs.nixlore.dev> <186216.patch.822a9fd0e8d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186216#discussion_r944216858
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/udns/default.nix b/pkgs/development/libraries/udns/default.nix
> @@ -16,7 +16,20 @@ stdenv.mkDerivation rec {
> [...]
> +  postPatch =
> +    if stdenv.isDarwin
> +    then
> +      ''
> +        substituteInPlace Makefile.in \
> +          --replace --soname, -install_name,$out/lib/
> +      ''
> +    else "";

quotes are not needed but improve readability here.

```suggestion
  postPatch = lib.optionalString stdenv.isDarwin ''
    substituteInPlace Makefile.in \
      --replace "--soname," "-install_name,$out/lib/"
  '';
```

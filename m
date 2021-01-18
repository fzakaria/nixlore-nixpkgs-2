From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:53:50 +0000
Message-ID: <104849.rc559749321@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.7bc24e464c2c@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.7bc24e464c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559749321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lrzip/default.nix b/pkgs/tools/compression/lrzip/default.nix
> @@ -9,13 +9,13 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  buildInputs = [ zlib lzo bzip2 nasm perl ];
> +  nativeBuildInputs = [ nasm perl ];
> +  buildInputs = [ zlib lzo bzip2 ];
>  
> -  meta = {
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

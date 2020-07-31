From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 09:24:06 +0000
Message-ID: <94268.rc463503538@nixpkgs.nixlore.dev>
In-Reply-To: <94268.patch.f611a00844c9@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev> <94268.patch.f611a00844c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#discussion_r463503538
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -29,7 +31,7 @@ buildPythonPackage {
>      sha256 = "1bxgj569fzwv6jhcbl864nmlsi9x1k1r20aywjxc8b9b1zgqrlvc";
>    };
>  
> -  propagatedBuildInputs = [ zlib xz ncompress gzip bzip2 gnutar p7zip cabextract lzma pycrypto ]
> +  propagatedBuildInputs = [ zlib xz ncompress gzip bzip2 gnutar p7zip cabextract cramfsswap cramfsprogs lzma pycrypto ]
>    ++ stdenv.lib.optional visualizationSupport pyqtgraph;

I have not checked the other tools. I suspect they also should be in PATH rather than
`propagatedBuildInputs`.

```suggestion
  propagatedBuildInputs = [ zlib xz ncompress gzip bzip2 gnutar p7zip cabextract lzma pycrypto ]
  ++ stdenv.lib.optional visualizationSupport pyqtgraph;
  
   makeWrapperArgs = ["--prefix" "PATH" ":" (stdenv.lib.makeBinPath [ cramfsswap cramfsprogs ])];
```

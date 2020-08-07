From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 07 Aug 2020 13:31:26 +0000
Message-ID: <94268.rc467041634@nixpkgs.nixlore.dev>
In-Reply-To: <94268.rc463503538@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev> <94268.rc463503538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#discussion_r467041634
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

@Pamplemousse you don't want to change the PATH of your nix-shell but the PATH of the `binwalk` executable. If you execute binwalk from the nix store directly without nix-shell, than `cramfs` won't be in PATH. Note that nix-shell also packs propagated build inputs into your PATH, however those are not proper runtime dependencies but build dependencies instead.

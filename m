From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 07 Aug 2020 17:58:12 +0000
Message-ID: <94268.rc467188531@nixpkgs.nixlore.dev>
In-Reply-To: <94268.rc463503538@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev> <94268.rc463503538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#discussion_r467188531
X-GitHub-Login: Pamplemousse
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

@Mic92 , thanks for the explanation. So, if I understand correctly:
Using the `makeWrapperArgs ...` allows to solve the error (aforementioned in the first comment) both when invoking `binwalk` from a `nix-shell`, but also from the executable in the nix store.

As for the second part of your remark, I am not quite sure I get the full implications of what you say:
  * So, adding `cramfsswap cramfsprogs` to the `propagatedBuildInputs` do not make them runtime dependencies... Is it only incidental that without `makeWrapperArgs`, and using `nix-shell` (because they are added to its `PATH`) the error was solved when I tested?
  * I kinda hoped those binaries to be available in the shell when importing `binwalk`, is that an over-expectation? (i.e. it is "normal" for import of python modules not to expose in the `nix-shell` the binaries they rely on)

From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 17:05:38 +0000
Message-ID: <94268.rc463727276@nixpkgs.nixlore.dev>
In-Reply-To: <94268.rc463503538@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev> <94268.rc463503538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#discussion_r463727276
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

@jonringer, you made a similar proposition below: What is that supposed to do?

I am not too sure I am testing that correctly :confused:: I don't see any difference when I am adding the aforementioned line:
```bash
# cramfsswap is still not available via the binwalk package
$ nix-shell --pure -p 'python3.withPackages(ps: with ps; [binwalk])' --run "cramfsswap"
/tmp/nix-shell-13495-0/rc: line 1: cramfsswap: command not found

# while it works when imported itself
$ nix-shell --pure -p cramfsswap --run "cramfsswap"
Usage: cramfsswap <in> <out>
```

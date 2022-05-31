From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] borgbackup: need either pyfuse3 or llfuse
Date: Tue, 31 May 2022 10:49:10 +0000
Message-ID: <175550.rc885489965@nixpkgs.nixlore.dev>
In-Reply-To: <175550.patch.a3859b796fea@nixpkgs.nixlore.dev>
References: <175550@nixpkgs.nixlore.dev> <175550.patch.a3859b796fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175550#discussion_r885489965
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfuse3/default.nix b/pkgs/development/python-modules/pyfuse3/default.nix
> @@ -1,20 +1,45 @@
> [...]
>  buildPythonPackage rec {
>    pname = "pyfuse3";
>    version = "3.2.1";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "22d146dac59a8429115e9a93317975ea54b35e0278044a94d3fac5b4ad5f7e33";
> +  disabled = pythonOlder "3.5";

I've just set this to disabled on `pythonAtLeast "3.10"`, because that seemed reasonable when looking at hydra. So you'll need to rebase this.

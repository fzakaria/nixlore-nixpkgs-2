From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Sun, 13 Feb 2022 02:44:59 +0000
Message-ID: <159099.rc805230613@nixpkgs.nixlore.dev>
In-Reply-To: <159099.rc805208999@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev> <159099.rc805208999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#discussion_r805230613
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -108,7 +108,8 @@ let
>        libjpeg_turbo
>        numpy
>        pkgs.flatbuffers
> -      pkgs.protobuf
> +      # See https://github.com/google/jax/issues/9534.
> +      pkgs.protobuf3_12

Ok I just tested this and everything seems to work fine.
```
❯ NIX_PATH=.. nix-shell -p python3Packages.jaxlib python3Packages.tensorflow                                  

[nix-shell:~/dev/nixpkgs]$ echo $PYTHONPATH | tr ':' '\n' | grep protobuf
/nix/store/j7jbqfagpar0h2xvklzxrjp74443fqaf-python3.9-protobuf-3.19.3/lib/python3.9/site-packages

[nix-shell:~/dev/nixpkgs]$ echo $LD_LIBRARY_PATH | tr ':' '\n' | grep protobuf

[nix-shell:~/dev/nixpkgs]$ echo $PATH | tr ':' '\n' | grep protobuf
/nix/store/kyajg85hhf8anb8rk0j5dpg9ma9yyyxk-protobuf-3.19.3/bin

[nix-shell:~/dev/nixpkgs]$ python
Python 3.9.10 (main, Jan 13 2022, 23:32:03) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import jaxlib
>>> import tensorflow
>>> 
```
I think because protobuf isn't in `propagatedBuildInputs` in jaxlib.

Does this look ok to you @ndl? Is there anything I might be missing?

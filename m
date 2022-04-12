From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Tue, 12 Apr 2022 21:18:57 +0000
Message-ID: <166879.rc848877882@nixpkgs.nixlore.dev>
In-Reply-To: <166879.rc848348642@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev> <166879.rc848348642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#discussion_r848877882
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -181,6 +181,26 @@ with pkgs;
>        }
>      '');
>  
> +  # libtool.m4 prior to version 2.4.7 invokes "/usr/bin/file", and is vendored into many ./configure scripts
> +  replaceUsrBinFile =

> the `./configure` script that ships with `file-5.41.tar.gz` tries to call `/usr/bin/file`! The package _ships with_ a circular dependency!

> I would love to do that but I can't figure out how to thread the reference to `${buildPackages.file}` down into `setup.sh`. Also even if I could do that, it would create a circular dependency in many cases, wouldn't it?

I should add that these are two arguments for considering putting `file` in the bootstrap-tools.  I know that adding more stuff to the bootstrap-tools is never an easy decision, but when you have packages that depend on themselves (like a C compiler) and which 99% of the ecosystem has a vendored dependency upon, well... that's sort of what the bootstrap-files is for.

Then we could have `fixLibtool()` replace `/usr/bin/file` with `file`, since the bootstrap-tools `bin` directory is always in the `$PATH`.  So there wouldn't be any need to thread the package reference down into there through the nixlang code.

It's ugly, but so is the problem that it fixes.

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 12:29:53 +0000
Message-ID: <234859.rc1215489540@nixpkgs.nixlore.dev>
In-Reply-To: <234859.rc1214888422@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.rc1214888422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1215489540
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/llvm.nix b/pkgs/os-specific/darwin/cctools/llvm.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  outputs = [ "out" "dev" "man" ];
> +
> +  buildCommand = ''
> +    mkdir -p "$out/bin"
> +
> +    ln -s "${lib.getDev cctools-port}" "$dev"
> +    ln -s "${lib.getMan cctools-port}" "$man"

The current version of the commit addresses the man pages issue. It takes the cctools ones from cctools and the LLVM ones from LLVM.

I made whether to include them conditional because the LLVM man pages require a bunch of Python dependencies. For the stdenv build, they aren’t built because they’re not included in the output. If a user builds the man pages, they’ll get the mix appropriate to the tools in darwin.cctools-port.out.

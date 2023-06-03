From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 11:49:58 +0000
Message-ID: <234859.rc1215460077@nixpkgs.nixlore.dev>
In-Reply-To: <234859.rc1214888422@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.rc1214888422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1215460077
X-GitHub-Login: toonn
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

The `dev` part isn`t a problem (I see you've already removed it. If you think it's better to have things depend on cctools-port explicitly, making this less of a drop-in replacement, that's OK but I'm fine with this either way).

It's just taking the cctools man pages even though the binaries are from LLVM that seems like it could potentially cause confusion. Maybe we can unconditionally include the cctools man pages for the binaries coming from cctools? The missing man pages for the LLVM tools will probably prompt people to use the `-h/--help` which will hopefully give a hint that the tool comes from LLVM.

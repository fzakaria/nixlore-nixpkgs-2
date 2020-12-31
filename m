From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Thu, 31 Dec 2020 12:57:17 +0000
Message-ID: <105815.rc550478141@nixpkgs.nixlore.dev>
In-Reply-To: <105815.patch.bacce7e6c36e@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.patch.bacce7e6c36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r550478141
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -141,12 +178,25 @@ let
> [...]
> +
> +          echo "Testing interpreted languages"
> +          $out/bin/graalpython -c 'print(1 + 1)'
> +          $out/bin/ruby -e 'puts(1 + 1)'
> +          $out/bin/node -e 'console.log(1 + 1)'
> +
> +          echo '1 + 1' | $out/bin/graalpython
> +          echo '1 + 1' | $out/bin/irb

Still having `Could not find OpenSSL headers, install via Homebrew or MacPorts or set OPENSSL_PREFIX`.

`OPENSSL_PREFIX=${openssl} bash $out/languages/ruby/lib/truffle/post_install_hook.sh` may resolve this, but it results in ``<internal:core> core/kernel.rb:260:in `require': Library "/usr/lib/libSystem.B.dylib" does not exist. (RuntimeError)``. I have no idea how to fix this.

Linux version also have a problem. `bin/ruby -e 'require "openssl"'` results in ``languages/ruby/lib/mri/openssl.so:in `<LoadModulesNode>': libtruffleruby.so: cannot open shared object file: No such file or directory (NFIUnsatisfiedLinkError) (RuntimeError)``

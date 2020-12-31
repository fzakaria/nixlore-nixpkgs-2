From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Thu, 31 Dec 2020 13:49:46 +0000
Message-ID: <105815.rc550487145@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550478141@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550478141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r550487145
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

`languages/ruby/lib/mri/openssl.so` requires `libssl.so.10` and `libcrypto.so.10` but we only have `libssl.so.1.1` and `libcrypto.so.1.1`.  Neither `patchelf --set-rpath ${openssl_1_0_2}` nor `patchelf --replace-needed libssl.so.10 libssl.so.1.1 --replace-needed libcrypto.so.10 libcrypto.so.1.1 --set-rpath ${openssl}` work.  It checks OpenSSL version at runtime.  The standard way to fix this is using `languages/ruby/lib/truffle/post_install_hook.sh`, but it invokes `languages/llvm/native/bin/clang` and it not works.  I have no idea how to fix this.

From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Mon, 01 Feb 2021 22:42:59 +0000
Message-ID: <105815.rc568191941@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550913370@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550913370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r568191941
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -141,13 +178,33 @@ let
> [...]
> +
> +          echo '1 + 1' | $out/bin/graalpython
> +
> +          # TODO: `irb` on MacOS gives an error saying "Could not find OpenSSL
> +          # headers, install via Homebrew or MacPorts or set OPENSSL_PREFIX", even
> +          # though `openssl` is in `propagatedBuildInputs`. For more details see:
> +          # https://github.com/NixOS/nixpkgs/pull/105815
> +          # echo '1 + 1' | $out/bin/irb

There maybe other ruby issues lurking on Darwin due to https://github.com/oracle/truffleruby/issues/2158.(at least on the newest version Big Sur). Looks like a fix was merged into `21.0.0`. Awesome work on this BTW!

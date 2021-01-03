From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Sun, 03 Jan 2021 10:09:46 +0000
Message-ID: <105815.rc550984972@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550913370@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550913370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r550984972
X-GitHub-Login: stevana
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

@taku0 pointed out in the comments above that ruby is broken on Linux as well (even though that particular test would pass).

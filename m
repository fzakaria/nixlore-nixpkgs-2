From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Mon, 02 Jan 2023 08:43:03 +0000
Message-ID: <208478.rc1059892680@nixpkgs.nixlore.dev>
In-Reply-To: <208478.rc1059880112@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev> <208478.rc1059880112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#discussion_r1059892680
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -1,8 +1,55 @@
> [...]
> +#      done
> +#
> +# To verify which stdenv was used to build a given final package:
> +#     $ nix-store --query --graph $(nix-instantiate -A stdenv) |
> +#       grep -P -v '[.]sh|[.]patch|bash|[.]tar' |
> +#       grep -P '.*stdenv.*->.*glibc-2'
> +#     "...-bootstrap-stage2-stdenv-linux.drv" -> "...-glibc-2.35-224.drv";
> +

TIL about `nix-tree`!

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sun, 16 Apr 2023 13:38:34 +0000
Message-ID: <226218.rc1167926644@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167430934@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167430934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167926644
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,82 @@
> [...]
> +# Open Type layout support, (substituting glyphs with opentype fonts)
> +, enableOtl ? true
> +, harfbuzz # can be replaced with libotf
> +, enableBidi ? true
> +, fribidi
> +, enableM17n ? !stdenv.isDarwin
> +, m17n_lib
> +, enableSsh2 ? true

> Usually we follow the configuration script provided by the upstream software itself. If they use `--enable-ssh2` we use `enableSsh2`. If they use `--with-hugetlb` we use `withHugetlb`.

I agree, though the `--with-x=yes` is an exception in this particular package.

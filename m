From: "pkrzaczkowski-hippo" <pkrzaczkowski-hippo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.phalcon: init at 5.3.0
Date: Fri, 08 Sep 2023 14:37:05 +0000
Message-ID: <254026.rc1319957275@nixpkgs.nixlore.dev>
In-Reply-To: <254026.rc1319953053@nixpkgs.nixlore.dev>
References: <254026@nixpkgs.nixlore.dev> <254026.rc1319953053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254026#discussion_r1319957275
X-GitHub-Login: pkrzaczkowski-hippo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  internalDeps = [ php.extensions.session php.extensions.pdo ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ pcre2 ];
> +
> +  sourceRoot = "${src.name}/build/phalcon";

If it's omitted `sourceRoot` is set to `.` and phpize is complaining it is not able to find `config.m4` as in this repo it's not located in root folrder but here => https://github.com/phalcon/cphalcon/tree/master/build/phalcon

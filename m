From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Wed, 27 Sep 2023 15:10:11 +0000
Message-ID: <197607.rc1338767645@nixpkgs.nixlore.dev>
In-Reply-To: <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1338767645
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -181,6 +181,104 @@
> [...]
> +          '';
> +
> +      # Replace the hard-coded paths in the dylib with nixpkgs equivalents.
> +      fixupPhase = lib.strings.optionalString stdenv.targetPlatform.isDarwin ''
> +        ${stdenv.cc.bintools.targetPrefix}install_name_tool \
> +          -change /usr/lib/libiconv.2.dylib ${libiconv}/lib/libiconv.2.dylib \
> +          -change /opt/homebrew/lib/libodbcinst.2.dylib ${unixODBC}/lib/libodbcinst.2.dylib \
> +          $out/lib/libmsodbcsql.${versionMajor}.dylib

Same here, value from `passthru` could be used.

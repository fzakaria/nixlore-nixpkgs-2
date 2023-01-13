From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libversion: 3.0.1 -> 3.0.2
Date: Fri, 13 Jan 2023 21:48:58 +0000
Message-ID: <209269.rc1070098617@nixpkgs.nixlore.dev>
In-Reply-To: <209269.patch.b442eab8e92c@nixpkgs.nixlore.dev>
References: <209269@nixpkgs.nixlore.dev> <209269.patch.b442eab8e92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209269#discussion_r1070098617
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libversion/default.nix b/pkgs/development/libraries/libversion/default.nix
> @@ -2,19 +2,28 @@
> [...]
> -  doCheck = true;
> +  cmakeFlags = [
> +    # https://github.com/NixOS/nixpkgs/issues/144170
> +    # the cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR correctly
> +    # (setting it to an absolute path causes include files to go to $out/$out/include,
> +    #  because the absolute path is interpreted with root at $out).
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"

This should no longer be necessary in next version: https://github.com/repology/libversion/compare/3.0.2...3.0.3

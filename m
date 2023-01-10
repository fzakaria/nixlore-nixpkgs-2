From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/generators: add RFC42-style libconfig format
Date: Tue, 10 Jan 2023 13:16:52 +0000
Message-ID: <208747.rc1065772858@nixpkgs.nixlore.dev>
In-Reply-To: <208747.rc1065662348@nixpkgs.nixlore.dev>
References: <208747@nixpkgs.nixlore.dev> <208747.rc1065662348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208747#discussion_r1065772858
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -417,4 +417,48 @@ rec {
> [...]
> +          };
> +        in valueType;
> +      generate = name: value:
> +        let
> +          output = pkgs.writeText name (lib.generators.toLibconfig { } value);
> +          validator = pkgs.runCommandCC "libconfig-validator" { buildInputs = [ pkgs.libconfig ]; } ''
> +          $CC -lconfig -x c - -o "$out" <<EOF
> +//    Copyright (C) 2005-2023  Mark A Lindner, ckie

I think I wanted to do something like that before it got lost in organizational hell, done now. Thanks :)

(Also, confirmed validator doesn't rebuild every time now)

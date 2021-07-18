From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.postcss-cli: add passthru.tests
Date: Sun, 18 Jul 2021 12:48:57 +0000
Message-ID: <130204.rc671837896@nixpkgs.nixlore.dev>
In-Reply-To: <130204.patch.703b9b144c5b@nixpkgs.nixlore.dev>
References: <130204@nixpkgs.nixlore.dev> <130204.patch.703b9b144c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130204#discussion_r671837896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -276,6 +276,11 @@ let
>            --prefix NODE_PATH : ${self.postcss}/lib/node_modules \
>            --prefix NODE_PATH : ${self.autoprefixer}/lib/node_modules
>        '';
> +      passthru.tests = {
> +        simple-execution = pkgs.callPackage ./package-tests/postcss-cli.nix {
> +          inherit (self) postcss-cli;
> +        };
> +      };

It is also relevant for the autoprefixer package. You could add it there as well.

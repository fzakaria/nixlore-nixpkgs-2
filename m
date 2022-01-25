From: "gin66" <gin66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Tue, 25 Jan 2022 22:11:48 +0000
Message-ID: <155149.rc792162567@nixpkgs.nixlore.dev>
In-Reply-To: <155149.rc788288386@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev> <155149.rc788288386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#discussion_r792162567
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "wg_netmanager-v${version}";
> +    sha256 = "1fbrgn1hnygfy337r52dhrq8h2lzdr0b675ys738ibiwwm6s558z";
> +  };
> +
> +  # related to the Cargo.lock file
> +  cargoSha256 = "0wj6rlj5iyzgx5xxzd4mmza2kiwfnpyi918w7gb03hqppzd2xkrr";
> +
> +  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;

If I use other rust example (like dogdns) I get this error. Here I have copied dogdns/default.nix and only change the package name. Perhaps the upstream nix-build system is broken ?:
```
error: anonymous function at /home/jochen/src/nixpkgs/pkgs/tools/networking/wg-netmanager/default.nix:1:1 called without required argument 'Security'

       at /home/jochen/src/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /home/jochen/src/nixpkgs/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /home/jochen/src/nixpkgs/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /home/jochen/src/nixpkgs/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /home/jochen/src/nixpkgs/pkgs/top-level/all-packages.nix:10759:19:

        10758|
        10759|   wg-netmanager = callPackage ../tools/networking/wg-netmanager { };
             |                   ^
        10760|

```

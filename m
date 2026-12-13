From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guile_3_0, chicken, erlang, neovim-unwrapped and 3 more: fix shebangs and enable strictDeps
Date: Sun, 13 Dec 2026 21:04:25 +0000
Message-ID: <602004.rc4906220088@nixpkgs.nixlore.dev>
In-Reply-To: <602004.patch.dfeafcbe08d9@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev> <602004.patch.dfeafcbe08d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004#discussion_r4906220088
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213210425._ze51bLUWj-62J_3Wzgp-DeYYAU1wTxuaudGXXRYmXk@z>

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -123,7 +124,12 @@ let
>              # example externalDeps': [ { name = "CRYPTO"; dep = pkgs.openssl; } ]
>              externalDeps' = lib.filter (dep: !lib.isDerivation dep) self.externalDeps;
>            in
> -          [ luarocks_bootstrap ] ++ buildInputs ++ (map (d: d.dep) externalDeps');
> +          [ luarocks_bootstrap ]
> +          # luarocks writes a "#!/bin/sh" launcher for every program of a rock,
> +          # and patchShebangs can only resolve it with a shell in the host inputs.
> +          ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive

```suggestion
          ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
            bashNonInteractive
          ]
```

From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: denoPackages: init
Date: Sat, 15 Oct 2022 11:01:41 +0000
Message-ID: <196124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196124
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add some nix boilerplate code to nixpkgs, to build deno packages

### why

most deno scripts "just work" by calling `deno main.ts`

but ...

there are cases where we want to

* build native dependencies, with buildInputs from nixpkgs
  * [webview_deno](https://github.com/webview/webview_deno) needs a `webview.so` library (see [webview_deno-nix](https://github.com/milahu/webview_deno-nix) using [deno2nix](https://github.com/SnO2WMaN/deno2nix))
* install binaries to `$PATH` (temporary install in a nix-shell)
  * [udd](https://github.com/hayd/deno-udd) (a dependency manager for deno)
  * [package managers](https://deno.land/x?query=package%20manager)
* use deno in nixpkgs
* use `/nix/store` instead of `$HOME/.cache/deno/deps`
* fetch packages from different mirrors

### early draft

https://github.com/milahu/nur-packages/tree/master/pkgs/deno/pkgs

### deno

[nixpkgs/pkgs/development/web/deno](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/deno/default.nix)

### deno vendor

caching dependency folders

* simple
* redundant files in `/nix/store` (no sharing)

https://deno.land/manual@v1.26.1/tools/vendor

> `deno vendor <specifiers>...` will download all remote dependencies of the specified modules into a local vendor folder.
```sh
deno vendor main.ts

deno run --no-remote --import-map=vendor/import_map.json main.ts
```
### deno cache

caching dependency files

* sharing files with other derivations
* incremental updates

https://deno.land/manual@v1.26.1/linking_to_external_code/integrity_checking
```sh
export DENO_DIR=/tmp/deno

deno cache --lock=lock.json --lock-write src/deps.ts

find $DENO_DIR/deps

deno run --lock=lock.json --cached-only mod.ts
```
the result of `deno cache` is not deterministic
as the `$DENO_DIR/deps/**/*.meta` files store the download time and http headers.
this problem is solved by [deno2nix](https://github.com/SnO2WMaN/deno2nix)

### package mirrors

https://deno.land/

<blockquote>

Deno Third Party Modules

deno.land/x is a hosting service for Deno scripts. It caches releases of open-source modules stored on GitHub and serves them at an easy-to-remember domain.

Deno can import modules from any location on the web, like GitHub, a personal webserver, or a CDN like [esm.sh](https://esm.sh/), [Skypack](https://www.skypack.dev/), [jspm.io](https://jspm.io/) or [jsDelivr](https://www.jsdelivr.com/).

</blockquote>

https://deno.land/manual@v1.26.1/node/cdns

<blockquote>

</blockquote>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196124

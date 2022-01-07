From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lemmy-ui fails to build
Date: Fri, 07 Jan 2022 02:01:31 +0000
Message-ID: <153794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153794
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

lemmy-ui fails to build

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout b0779163d20cbf1eeb5cd7eba538a1194fb40155
2. `nix-build -A lemmy-ui`
```
unpacking sources
unpacking source archive /nix/store/vzpayrfw0yiydl2izjk6x471h8hq8aad-source
source root is source
patching sources
configuring
building
yarn run v1.22.17
$ yarn clean && node generate_translations.js
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ yarn run rimraf dist
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ /build/source/deps/lemmy-ui/node_modules/.bin/rimraf dist
$ webpack --mode=production
assets by status 3.09 MiB [cached] 32 assets
orphan modules 1.13 MiB [orphan] 184 modules
runtime modules 663 bytes 3 modules
built modules 1.13 MiB [built]
  modules by path ./src/ 1.13 MiB
    ./src/server/index.tsx + 183 modules 1.13 MiB [not cacheable] [built] [code generated]
    ./src/shared/components/app/styles.scss 39 bytes [built] [code generated] [1 error]
  external "tributejs" 42 bytes [built] [code generated]
  external "choices.js" 42 bytes [built] [code generated]

ERROR in ./src/shared/components/app/styles.scss (./src/shared/components/app/styles.scss.webpack[javascript/auto]!=!../../node_modules/css-loader/dist/cjs.js!../../node_modules/sass-loader/dist/cjs.js!./src/shared/components/app/styles.scss)
Module Error (from ../../node_modules/sass-loader/dist/cjs.js):
The module '/build/source/node_modules/node-sass/vendor/linux-x64-93/binding.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 83. This version of Node.js requires
NODE_MODULE_VERSION 93. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).
 @ ./src/shared/components/app/styles.scss
 @ ./src/shared/components/app/app.tsx 16:0-23
 @ ./src/server/index.tsx 13:0-51 127:48-51

ERROR in ./src/shared/components/app/styles.scss (./src/shared/components/app/styles.scss.webpack[javascript/auto]!=!../../node_modules/css-loader/dist/cjs.js!../../node_modules/sass-loader/dist/cjs.js!./src/shared/components/app/styles.scss)
Module build failed (from ../../node_modules/css-loader/dist/cjs.js):
Error: PostCSS received undefined instead of CSS string
    at new Input (/build/source/node_modules/postcss/lib/input.js:24:13)
    at parse (/build/source/node_modules/postcss/lib/parse.js:8:15)
    at new LazyResult (/build/source/node_modules/postcss/lib/lazy-result.js:133:16)
    at Processor.process (/build/source/node_modules/postcss/lib/processor.js:36:12)
    at Object.loader (/build/source/node_modules/css-loader/dist/index.js:128:51)
 @ ./src/shared/components/app/styles.scss
 @ ./src/shared/components/app/app.tsx 16:0-23
 @ ./src/server/index.tsx 13:0-51 127:48-51

ERROR in ./src/shared/components/app/styles.scss
Module build failed (from ../../node_modules/mini-css-extract-plugin/dist/loader.js):
HookWebpackError: Module build failed (from ../../node_modules/css-loader/dist/cjs.js):
Error: PostCSS received undefined instead of CSS string
    at new Input (/build/source/node_modules/postcss/lib/input.js:24:13)
    at parse (/build/source/node_modules/postcss/lib/parse.js:8:15)
    at new LazyResult (/build/source/node_modules/postcss/lib/lazy-result.js:133:16)
    at Processor.process (/build/source/node_modules/postcss/lib/processor.js:36:12)
    at Object.loader (/build/source/node_modules/css-loader/dist/index.js:128:51)
    at tryRunOrWebpackError (/build/source/node_modules/webpack/lib/HookWebpackError.js:88:9)
    at __webpack_require_module__ (/build/source/node_modules/webpack/lib/Compilation.js:4979:12)
    at __webpack_require__ (/build/source/node_modules/webpack/lib/Compilation.js:4936:18)
    at /build/source/node_modules/webpack/lib/Compilation.js:5007:20
    at symbolIterator (/build/source/node_modules/neo-async/async.js:3485:9)
    at done (/build/source/node_modules/neo-async/async.js:3527:9)
    at Hook.eval [as callAsync] (eval at create (/build/source/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:15:1)
    at Hook.CALL_ASYNC_DELEGATE [as _callAsync] (/build/source/node_modules/tapable/lib/Hook.js:18:14)
    at /build/source/node_modules/webpack/lib/Compilation.js:4914:43
    at symbolIterator (/build/source/node_modules/neo-async/async.js:3482:9)
-- inner error --
Error: Module build failed (from ../../node_modules/css-loader/dist/cjs.js):
Error: PostCSS received undefined instead of CSS string
    at new Input (/build/source/node_modules/postcss/lib/input.js:24:13)
    at parse (/build/source/node_modules/postcss/lib/parse.js:8:15)
    at new LazyResult (/build/source/node_modules/postcss/lib/lazy-result.js:133:16)
    at Processor.process (/build/source/node_modules/postcss/lib/processor.js:36:12)
    at Object.loader (/build/source/node_modules/css-loader/dist/index.js:128:51)
    at Object.<anonymous> (/build/source/node_modules/css-loader/dist/cjs.js!/build/source/node_modules/sass-loader/dist/cjs.js!/build/source/deps/lemmy-ui/src/shared/components/app/styles.scss:1:7)
    at /build/source/node_modules/webpack/lib/javascript/JavascriptModulesPlugin.js:432:11
    at Hook.eval [as call] (eval at create (/build/source/node_modules/tapable/lib/HookCodeFactory.js:19:10), <anonymous>:7:1)
    at Hook.CALL_DELEGATE [as _call] (/build/source/node_modules/tapable/lib/Hook.js:14:14)
    at /build/source/node_modules/webpack/lib/Compilation.js:4981:39
    at tryRunOrWebpackError (/build/source/node_modules/webpack/lib/HookWebpackError.js:83:7)
    at __webpack_require_module__ (/build/source/node_modules/webpack/lib/Compilation.js:4979:12)
    at __webpack_require__ (/build/source/node_modules/webpack/lib/Compilation.js:4936:18)
    at /build/source/node_modules/webpack/lib/Compilation.js:5007:20
    at symbolIterator (/build/source/node_modules/neo-async/async.js:3485:9)

Generated code for /build/source/node_modules/css-loader/dist/cjs.js!/build/source/node_modules/sass-loader/dist/cjs.js!/build/source/deps/lemmy-ui/src/shared/components/app/styles.scss
1 | throw new Error("Module build failed (from ../../node_modules/css-loader/dist/cjs.js):\nError: PostCSS received undefined instead of CSS string\n    at new Input (/build/source/node_modules/postcss/lib/input.js:24:13)\n    at parse (/build/source/node_modules/postcss/lib/parse.js:8:15)\n    at new LazyResult (/build/source/node_modules/postcss/lib/lazy-result.js:133:16)\n    at Processor.process (/build/source/node_modules/postcss/lib/processor.js:36:12)\n    at Object.loader (/build/source/node_modules/css-loader/dist/index.js:128:51)");
 @ ./src/shared/components/app/app.tsx 16:0-23
 @ ./src/server/index.tsx 13:0-51 127:48-51

1 error has detailed information that is not shown.
Use 'stats.errorDetails: true' resp. '--stats-error-details' to show it.

webpack 5.64.1 compiled with 3 errors in 12721 ms

assets by status 3.99 MiB [cached] 32 assets
orphan modules 1.91 MiB [orphan] 432 modules
runtime modules 1.25 KiB 6 modules
built modules 3.23 MiB [built]
  javascript modules 3.07 MiB
    modules by path ../../node_modules/ 1.53 MiB 256 modules
    modules by path ./src/ 1.53 MiB
      ./src/client/index.tsx + 260 modules 1.53 MiB [built] [code generated]
      ./src/shared/components/app/styles.scss 39 bytes [built] [code generated] [1 error]
  json modules 170 KiB
    ../../node_modules/mimoza/node_modules/mime-db/db.json 142 KiB [built] [code generated]
    ../../node_modules/entities/lib/maps/entities.json 28.4 KiB [built] [code generated]

ERROR in ./src/shared/components/app/styles.scss (./src/shared/components/app/styles.scss.webpack[javascript/auto]!=!../../node_modules/css-loader/dist/cjs.js!../../node_modules/sass-loader/dist/cjs.js!./src/shared/components/app/styles.scss)
Module Error (from ../../node_modules/sass-loader/dist/cjs.js):
Module did not self-register: '/build/source/node_modules/node-sass/vendor/linux-x64-93/binding.node'.
 @ ./src/shared/components/app/styles.scss
 @ ./src/shared/components/app/app.tsx 16:0-23
 @ ./src/client/index.tsx 4:0-51 9:36-39

ERROR in ./src/shared/components/app/styles.scss (./src/shared/components/app/styles.scss.webpack[javascript/auto]!=!../../node_modules/css-loader/dist/cjs.js!../../node_modules/sass-loader/dist/cjs.js!./src/shared/components/app/styles.scss)
Module build failed (from ../../node_modules/css-loader/dist/cjs.js):
Error: PostCSS received undefined instead of CSS string
    at new Input (/build/source/node_modules/postcss/lib/input.js:24:13)
    at parse (/build/source/node_modules/postcss/lib/parse.js:8:15)
    at new LazyResult (/build/source/node_modules/postcss/lib/lazy-result.js:133:16)
    at Processor.process (/build/source/node_modules/postcss/lib/processor.js:36:12)
    at Object.loader (/build/source/node_modules/css-loader/dist/index.js:128:51)
 @ ./src/shared/components/app/styles.scss
 @ ./src/shared/components/app/app.tsx 16:0-23
 @ ./src/client/index.tsx 4:0-51 9:36-39

ERROR in ./src/shared/components/app/styles.scss
Module build failed (from ../../node_modules/mini-css-extract-plugin/dist/loader.js):
HookWebpackError: Module build failed (from ../../node_modules/css-loader/dist/cjs.js):
Error: PostCSS received undefined instead of CSS string
    at new Input (/build/source/node_modules/postcss/lib/input.js:24:13)
    at parse (/build/source/node_modules/postcss/lib/parse.js:8:15)
    at new LazyResult (/build/source/node_modules/postcss/lib/lazy-result.js:133:16)
    at Processor.process (/build/source/node_modules/postcss/lib/processor.js:36:12)
    at Object.loader (/build/source/node_modules/css-loader/dist/index.js:128:51)
    at tryRunOrWebpackError (/build/source/node_modules/webpack/lib/HookWebpackError.js:88:9)
    at __webpack_require_module__ (/build/source/node_modules/webpack/lib/Compilation.js:4979:12)
    at __webpack_require__ (/build/source/node_modules/webpack/lib/Compilation.js:4936:18)
    at /build/source/node_modules/webpack/lib/Compilation.js:5007:20
    at symbolIterator (/build/source/node_modules/neo-async/async.js:3485:9)
    at done (/build/source/node_modules/neo-async/async.js:3527:9)
    at Hook.eval [as callAsync] (eval at create (/build/source/node_modules/tapable/lib/HookCodeFactory.js:33:10), <anonymous>:15:1)
    at Hook.CALL_ASYNC_DELEGATE [as _callAsync] (/build/source/node_modules/tapable/lib/Hook.js:18:14)
    at /build/source/node_modules/webpack/lib/Compilation.js:4914:43
    at symbolIterator (/build/source/node_modules/neo-async/async.js:3482:9)
-- inner error --
Error: Module build failed (from ../../node_modules/css-loader/dist/cjs.js):
Error: PostCSS received undefined instead of CSS string
    at new Input (/build/source/node_modules/postcss/lib/input.js:24:13)
    at parse (/build/source/node_modules/postcss/lib/parse.js:8:15)
    at new LazyResult (/build/source/node_modules/postcss/lib/lazy-result.js:133:16)
    at Processor.process (/build/source/node_modules/postcss/lib/processor.js:36:12)
    at Object.loader (/build/source/node_modules/css-loader/dist/index.js:128:51)
    at Object.<anonymous> (/build/source/node_modules/css-loader/dist/cjs.js!/build/source/node_modules/sass-loader/dist/cjs.js!/build/source/deps/lemmy-ui/src/shared/components/app/styles.scss:1:7)
    at /build/source/node_modules/webpack/lib/javascript/JavascriptModulesPlugin.js:432:11
    at Hook.eval [as call] (eval at create (/build/source/node_modules/tapable/lib/HookCodeFactory.js:19:10), <anonymous>:7:1)
    at Hook.CALL_DELEGATE [as _call] (/build/source/node_modules/tapable/lib/Hook.js:14:14)
    at /build/source/node_modules/webpack/lib/Compilation.js:4981:39
    at tryRunOrWebpackError (/build/source/node_modules/webpack/lib/HookWebpackError.js:83:7)
    at __webpack_require_module__ (/build/source/node_modules/webpack/lib/Compilation.js:4979:12)
    at __webpack_require__ (/build/source/node_modules/webpack/lib/Compilation.js:4936:18)
    at /build/source/node_modules/webpack/lib/Compilation.js:5007:20
    at symbolIterator (/build/source/node_modules/neo-async/async.js:3485:9)

Generated code for /build/source/node_modules/css-loader/dist/cjs.js!/build/source/node_modules/sass-loader/dist/cjs.js!/build/source/deps/lemmy-ui/src/shared/components/app/styles.scss
1 | throw new Error("Module build failed (from ../../node_modules/css-loader/dist/cjs.js):\nError: PostCSS received undefined instead of CSS string\n    at new Input (/build/source/node_modules/postcss/lib/input.js:24:13)\n    at parse (/build/source/node_modules/postcss/lib/parse.js:8:15)\n    at new LazyResult (/build/source/node_modules/postcss/lib/lazy-result.js:133:16)\n    at Processor.process (/build/source/node_modules/postcss/lib/processor.js:36:12)\n    at Object.loader (/build/source/node_modules/css-loader/dist/index.js:128:51)");
 @ ./src/shared/components/app/app.tsx 16:0-23
 @ ./src/client/index.tsx 4:0-51 9:36-39

1 error has detailed information that is not shown.
Use 'stats.errorDetails: true' resp. '--stats-error-details' to show it.

webpack 5.64.1 compiled with 3 errors in 23298 ms
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
builder for '/nix/store/7xjjrbbzwrq2c9wb340w3fanh3i6gpld-lemmy-ui.drv' failed with exit code 1
```
### Notify maintainers
@happysalada @billewanick

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.6-arch2-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels: `"nixpkgs-21.11.333896.a640d8394f3, nixpkgs-unstable-22.05pre335173.56cbe42f166"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153794

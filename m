From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: node-gyp is not using node headers. trying to download or using wrong version
Date: Mon, 10 Oct 2022 19:57:20 +0000
Message-ID: <195404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195404
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

node-gyp is not using node headers from the nodejs package

instead, node-gyp is trying to download node headers
or, it is trying to use a wrong version of node headers

... so #133319 is not working

## Steps To Reproduce

run `nix-build` on this `default.nix` file
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

stdenv.mkDerivation {

  name = "node-native-keymap";

  # https://github.com/Microsoft/node-native-keymap

  src = fetchFromGitHub {
    owner = "Microsoft";
    repo = "node-native-keymap";
    rev = "0f8cb001fdfa0ad107809c80122d3a9fc023fde1";
    sha256 = "sha256-exwgaqVkBDj4HqFTjcpVRj5aiFb1yBuHLsGccOKwKgE=";
  };

  buildInputs = [
    nodejs
    pkg-config
    gnumake
    python3
    xorg.libxkbfile
    xorg.libX11

    # error: npm ERR! code ENOTCACHEDTree buildDepseps
    #nodejs.pkgs.node-gyp
    #nodejs.pkgs.npm

    #nodePackages.node-gyp
  ];

  #dontConfigure = true;

  buildPhase = ''
    npm install
  '';

  installPhase = ''
    cp -r . $out
  '';
}
```
## Expected behavior

node-gyp should use node-headers from node

## patch for configure.js

invasive patch for `nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js`

tested with [writable-nix-store](https://discourse.nixos.org/t/writable-nix-store/18964)

this patch assumes that host == target (no cross-compiling)

probably the patch should come after the `if (gyp.opts.nodedir)` branch
to allow overriding `nodedir` via CLI
```diff
--- /a/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js	1970-01-01 01:00:01.000000000 +0100
+++ /b/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js	2022-10-10 21:09:32.935588814 +0200
@@ -15,6 +15,10 @@
 }
 
 function configure (gyp, argv, callback) {
+
+console.log(`node-gyp/lib/configure.js: process.argv:`);
+console.dir(process.argv);
+
   var python
   var buildDir = path.resolve('build')
   var buildBinsDir = path.join(buildDir, 'node_gyp_bins')
@@ -36,14 +40,32 @@
     // 'python' should be set by now
     process.env.PYTHON = python
 
+const enablePatch = true;
+if (enablePatch) {
+// nixos: fix node_root_dir and node_lib_file in nix-build
+const nodeBinPrefix = path.dirname(path.dirname(process.argv[0]));
+//if (fs.existsSync(path.join(nodeBinPrefix, 'include/node/v8.h'))) {
+if (fs.existsSync(path.join(nodeBinPrefix, 'include/node/common.gypi'))) {
+nodeDir = nodeBinPrefix;
+console.log(`node-gyp/lib/configure.js: nodeDir=${nodeDir} from process.argv[0]`);
+return createBuildDir();
+}
+}
+
     if (gyp.opts.nodedir) {
       // --nodedir was specified. use that for the dev files
       nodeDir = gyp.opts.nodedir.replace(/^~/, os.homedir())
 
+console.log(`node-gyp/lib/configure.js 40: nodeDir=${nodeDir}`);
+
       log.verbose('get node dir', 'compiling against specified --nodedir dev files: %s', nodeDir)
       createBuildDir()
     } else {
       // if no --nodedir specified, ensure node dependencies are installed
+console.log(`node-gyp/lib/configure.js 50: release.version=${release.version}`);
+console.log(`node-gyp/lib/configure.js 50: process.version=${process.version}`);
+console.log(`node-gyp/lib/configure.js 50: release.semver=${release.semver}`);
+//console.log(`node-gyp/lib/configure.js 50: =${}`);
       if ('v' + release.version !== process.version) {
         // if --target was given, then determine a target version to compile for
         log.verbose('get node dir', 'compiling against --target node version: %s', release.version)
@@ -61,12 +83,24 @@
       // into devdir. Otherwise only install if they're not already there.
       gyp.opts.ensure = !gyp.opts.tarball
 
+console.log(`node-gyp/lib/configure.js 70: release.version=${release.version}`);
+console.log(`node-gyp/lib/configure.js 70: gyp.opts.tarball=${gyp.opts.tarball}`);
+
+console.log(`node-gyp/lib/configure.js 70: calling gyp.commands.install`);
+// download gyp
+
       gyp.commands.install([release.version], function (err) {
         if (err) {
           return callback(err)
         }
         log.verbose('get node dir', 'target node version installed:', release.versionDir)
         nodeDir = path.resolve(gyp.devDir, release.versionDir)
+
+console.log(`node-gyp/lib/configure.js 70: nodeDir=${nodeDir}`);
+console.log(`node-gyp/lib/configure.js 70: gyp.devDir=${gyp.devDir}`);
+console.log(`node-gyp/lib/configure.js 70: release.versionDir=${release.versionDir}`);
+//console.log(`node-gyp/lib/configure.js 70: =${}`);
+
         createBuildDir()
       })
     }
```
### actual

with `enablePatch = false` in configure.js

node-gyp is trying to download node headers
```
gyp WARN EACCES current user ("nixbld") does not have permission to access the dev dir "/homeless-shelter/.cache/node-gyp/18.9.1"
gyp WARN EACCES attempting to reinstall using temporary dev dir "/build/.node-gyp"
gyp http GET https://nodejs.org/download/release/v18.9.1/node-v18.9.1-headers.tar.gz
gyp WARN install got an error, rolling back install
gyp WARN install got an error, rolling back install
gyp ERR! configure error 
gyp ERR! stack FetchError: request to https://nodejs.org/download/release/v18.9.1/node-v18.9.1-headers.tar.gz failed, reason: getaddrinfo EAI_AGAIN nodejs.org
```
note: `calling gyp.commands.install` should not be reached
```
nix-build

this derivation will be built:
  /nix/store/d92sb7k2gf0xx170fs5x9kzrfs2idf7m-node-native-keymap.drv
building '/nix/store/d92sb7k2gf0xx170fs5x9kzrfs2idf7m-node-native-keymap.drv'...
unpacking sources
unpacking source archive /nix/store/a71k2dgj5fsdsxw4ny7krw9c12vkvhmc-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
m#########.........] - idealTree: timing idealTree Completed in 58ms
> native-keymap@3.3.1 install
> node-gyp rebuild

gyp info it worked if it ends with ok
gyp info using node-gyp@9.1.0
gyp info using node@18.9.1 | linux | x64
node-gyp/lib/configure.js: process.argv:
[
  '/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/bin/node',
  '/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js',
  'rebuild'
]
gyp info find Python using Python version 3.10.7 found at "/nix/store/wyhbl43ycqn43d08v5fqj1j6ynf7nz73-python3-3.10.7/bin/python3"
node-gyp/lib/configure.js 50: release.version=18.9.1
node-gyp/lib/configure.js 50: process.version=v18.9.1
node-gyp/lib/configure.js 50: release.semver=18.9.1
node-gyp/lib/configure.js 70: release.version=18.9.1
node-gyp/lib/configure.js 70: gyp.opts.tarball=undefined
node-gyp/lib/configure.js 70: calling gyp.commands.install
gyp WARN EACCES current user ("nixbld") does not have permission to access the dev dir "/homeless-shelter/.cache/node-gyp/18.9.1"
gyp WARN EACCES attempting to reinstall using temporary dev dir "/build/.node-gyp"
gyp http GET https://nodejs.org/download/release/v18.9.1/node-v18.9.1-headers.tar.gz
gyp WARN install got an error, rolling back install
gyp WARN install got an error, rolling back install
gyp ERR! configure error 
gyp ERR! stack FetchError: request to https://nodejs.org/download/release/v18.9.1/node-v18.9.1-headers.tar.gz failed, reason: getaddrinfo EAI_AGAIN nodejs.org
gyp ERR! stack     at ClientRequest.<anonymous> (/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/minipass-fetch/lib/index.js:130:14)
gyp ERR! stack     at ClientRequest.emit (node:events:513:28)
gyp ERR! stack     at TLSSocket.socketErrorListener (node:_http_client:494:9)
gyp ERR! stack     at TLSSocket.emit (node:events:525:35)
gyp ERR! stack     at emitErrorNT (node:internal/streams/destroy:151:8)
gyp ERR! stack     at emitErrorCloseNT (node:internal/streams/destroy:116:3)
gyp ERR! stack     at process.processTicksAndRejections (node:internal/process/task_queues:82:21)
gyp ERR! System Linux 5.15.70
gyp ERR! command "/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/bin/node" "/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
gyp ERR! cwd /build/source
gyp ERR! node -v v18.9.1
gyp ERR! node-gyp -v v9.1.0
gyp ERR! not ok 
npm ERR! code 1
npm ERR! path /build/source
npm ERR! command failed
npm ERR! command sh -c -- node-gyp rebuild

npm ERR! Log files were not written due to an error writing to the directory: /homeless-shelter/.npm/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

error: builder for '/nix/store/d92sb7k2gf0xx170fs5x9kzrfs2idf7m-node-native-keymap.drv' failed with exit code 1;
       last 10 log lines:
       > gyp ERR! node-gyp -v v9.1.0
       > gyp ERR! not ok
       > npm ERR! code 1
       > npm ERR! path /build/source
       > npm ERR! command failed
       > npm ERR! command sh -c -- node-gyp rebuild
       > 
       > npm ERR! Log files were not written due to an error writing to the directory: /homeless-shelter/.npm/_logs
       > npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       > 
       For full logs, run 'nix log /nix/store/d92sb7k2gf0xx170fs5x9kzrfs2idf7m-node-native-keymap.drv'.
```
### expected

with `enablePatch = true` in configure.js
```
nix-build

this derivation will be built:
  /nix/store/8j34lbin0gqjxyzz8i6nsx6vhj9vqvsa-node-native-keymap.drv
building '/nix/store/8j34lbin0gqjxyzz8i6nsx6vhj9vqvsa-node-native-keymap.drv'...
unpacking sources
unpacking source archive /nix/store/a71k2dgj5fsdsxw4ny7krw9c12vkvhmc-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
m#########.........] - idealTree: timing idealTree Completed in 63ms
> native-keymap@3.3.1 install
> node-gyp rebuild

gyp info it worked if it ends with ok
gyp info using node-gyp@9.1.0
gyp info using node@18.9.1 | linux | x64
node-gyp/lib/configure.js: process.argv:
[
  '/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/bin/node',
  '/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js',
  'rebuild'
]
gyp info find Python using Python version 3.10.7 found at "/nix/store/wyhbl43ycqn43d08v5fqj1j6ynf7nz73-python3-3.10.7/bin/python3"
node-gyp/lib/configure.js: nodeDir=/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1 from process.argv[0]
gyp info spawn /nix/store/wyhbl43ycqn43d08v5fqj1j6ynf7nz73-python3-3.10.7/bin/python3
gyp info spawn args [
gyp info spawn args   '/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
gyp info spawn args   'binding.gyp',
gyp info spawn args   '-f',
gyp info spawn args   'make',
gyp info spawn args   '-I',
gyp info spawn args   '/build/source/build/config.gypi',
gyp info spawn args   '-I',
gyp info spawn args   '/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
gyp info spawn args   '-I',
gyp info spawn args   '/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/include/node/common.gypi',
gyp info spawn args   '-Dlibrary=shared_library',
gyp info spawn args   '-Dvisibility=default',
gyp info spawn args   '-Dnode_root_dir=/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1',
gyp info spawn args   '-Dnode_gyp_dir=/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp',
gyp info spawn args   '-Dnode_lib_file=/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/<(target_arch)/node.lib',
gyp info spawn args   '-Dmodule_root_dir=/build/source',
gyp info spawn args   '-Dnode_engine=v8',
gyp info spawn args   '--depth=.',
gyp info spawn args   '--no-parallel',
gyp info spawn args   '--generator-output',
gyp info spawn args   'build',
gyp info spawn args   '-Goutput_dir=.'
gyp info spawn args ]
gyp info spawn make
gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
make: Entering directory '/build/source/build'
  CXX(target) Release/obj.target/keymapping/src/string_conversion.o
  CXX(target) Release/obj.target/keymapping/src/keymapping.o
  CXX(target) Release/obj.target/keymapping/deps/chromium/x/keysym_to_unicode.o
  CXX(target) Release/obj.target/keymapping/src/keyboard_x.o
  SOLINK_MODULE(target) Release/obj.target/keymapping.node
  COPY Release/keymapping.node
make: Leaving directory '/build/source/build'
gyp info ok 

up to date, audited 1 package in 16s

found 0 vulnerabilities
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap
shrinking /nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap/build/Release/obj.target/keymapping/deps/chromium/x/keysym_to_unicode.o
patchelf: wrong ELF type
shrinking /nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap/build/Release/obj.target/keymapping/src/string_conversion.o
patchelf: wrong ELF type
shrinking /nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap/build/Release/obj.target/keymapping/src/keymapping.o
patchelf: wrong ELF type
shrinking /nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap/build/Release/obj.target/keymapping/src/keyboard_x.o
patchelf: wrong ELF type
shrinking /nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap/build/Release/obj.target/keymapping.node
shrinking /nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap/build/Release/keymapping.node
strip is /nix/store/j061mvdxw70xz20r2r0lr5lk0rcsjf9i-gcc-wrapper-11.3.0/bin/strip
patching script interpreter paths in /nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap
checking for references to /build/ in /nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap...
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
/nix/store/szpx1msanfbbl4a3iksps2g4qwns9wq4-node-native-keymap
```
## use case

build vscode from source #26698 #86122

### actual

with `enablePatch = false` in configure.js

fails at package `native-keymap`

output of `yarn install`

node version 18.9.1
node-gyp is trying to use headers in `/build/source/.cache/node-gyp/21.0.1`
(21.0.1 is the latest electron version. latest nodejs version is 18.10.0)

version mismatch causes build errors like
```
In file included from /build/source/.cache/node-gyp/21.0.1/include/node/v8-object.h:9,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/v8-array-buffer.h:13,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/v8.h:24,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/node.h:69,
                 from ../src/keymapping.cc:6:
/build/source/.cache/node-gyp/21.0.1/include/node/v8-maybe.h:106:45: error: 'is_lvalue_reference_v' is not a member of 'std'; did you mean 'is_lvalue_reference'?
  106 |   template <class U, std::enable_if_t<!std::is_lvalue_reference_v<U>>*>
      |                                             ^~~~~~~~~~~~~~~~~~~~~
      |                                             is_lvalue_reference
```
see also https://github.com/electron/electron/issues/35244
```
[4/4] Rebuilding all packages...
error /build/source/node_modules/native-keymap: Command failed.
Exit code: 1
Command: node-gyp rebuild
Arguments: 
Directory: /build/source/node_modules/native-keymap
Output:
gyp info it worked if it ends with ok
gyp info using node-gyp@9.1.0
gyp info using node@18.9.1 | linux | x64
gyp info find Python using Python version 3.10.7 found at "/nix/store/wyhbl43ycqn43d08v5fqj1j6ynf7nz73-python3-3.10.7/bin/python3"
node-gyp/lib/configure.js 70: nodeDir=/build/source/.cache/node-gyp/21.0.1
node-gyp/lib/configure.js 70: gyp.devDir=/build/source/.cache/node-gyp
node-gyp/lib/configure.js 70: release.versionDir=21.0.1
gyp info spawn /nix/store/wyhbl43ycqn43d08v5fqj1j6ynf7nz73-python3-3.10.7/bin/python3
gyp info spawn args [
gyp info spawn args   '/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
gyp info spawn args   'binding.gyp',
gyp info spawn args   '-f',
gyp info spawn args   'make',
gyp info spawn args   '-I',
gyp info spawn args   '/build/source/node_modules/native-keymap/build/config.gypi',
gyp info spawn args   '-I',
gyp info spawn args   '/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
gyp info spawn args   '-I',
gyp info spawn args   '/build/source/.cache/node-gyp/21.0.1/include/node/common.gypi',
gyp info spawn args   '-Dlibrary=shared_library',
gyp info spawn args   '-Dvisibility=default',
gyp info spawn args   '-Dnode_root_dir=/build/source/.cache/node-gyp/21.0.1',
gyp info spawn args   '-Dnode_gyp_dir=/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp',
gyp info spawn args   '-Dnode_lib_file=/build/source/.cache/node-gyp/21.0.1/<(target_arch)/node.lib',
gyp info spawn args   '-Dmodule_root_dir=/build/source/node_modules/native-keymap',
gyp info spawn args   '-Dnode_engine=v8',
gyp info spawn args   '--depth=.',
gyp info spawn args   '--no-parallel',
gyp info spawn args   '--generator-output',
gyp info spawn args   'build',
gyp info spawn args   '-Goutput_dir=.'
gyp info spawn args ]
gyp info spawn make
gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
make: Entering directory '/build/source/node_modules/native-keymap/build'
  CXX(target) Release/obj.target/keymapping/src/string_conversion.o
  CXX(target) Release/obj.target/keymapping/src/keymapping.o
In file included from /build/source/.cache/node-gyp/21.0.1/include/node/v8-object.h:9,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/v8-array-buffer.h:13,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/v8.h:24,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/node.h:69,
                 from ../src/keymapping.cc:6:
/build/source/.cache/node-gyp/21.0.1/include/node/v8-maybe.h:106:45: error: 'is_lvalue_reference_v' is not a member of 'std'; did you mean 'is_lvalue_reference'?
  106 |   template <class U, std::enable_if_t<!std::is_lvalue_reference_v<U>>*>
      |                                             ^~~~~~~~~~~~~~~~~~~~~
      |                                             is_lvalue_reference
/build/source/.cache/node-gyp/21.0.1/include/node/v8-maybe.h:106:66: warning: logical not is only applied to the left hand side of comparison [-Wlogical-not-parentheses]
  106 |   template <class U, std::enable_if_t<!std::is_lvalue_reference_v<U>>*>
      |                                                                  ^
/build/source/.cache/node-gyp/21.0.1/include/node/v8-maybe.h:106:67: error: template argument 1 is invalid
  106 |   template <class U, std::enable_if_t<!std::is_lvalue_reference_v<U>>*>
      |                                                                   ^
/build/source/.cache/node-gyp/21.0.1/include/node/v8-maybe.h:106:71: error: expected unqualified-id before '>' token
  106 |   template <class U, std::enable_if_t<!std::is_lvalue_reference_v<U>>*>
      |                                                                       ^
/build/source/.cache/node-gyp/21.0.1/include/node/v8-maybe.h:123:43: error: 'is_lvalue_reference_v' is not a member of 'std'; did you mean 'is_lvalue_reference'?
  123 | template <class T, std::enable_if_t<!std::is_lvalue_reference_v<T>>* = nullptr>
      |                                           ^~~~~~~~~~~~~~~~~~~~~
      |                                           is_lvalue_reference
/build/source/.cache/node-gyp/21.0.1/include/node/v8-maybe.h:123:64: warning: logical not is only applied to the left hand side of comparison [-Wlogical-not-parentheses]
  123 | template <class T, std::enable_if_t<!std::is_lvalue_reference_v<T>>* = nullptr>
      |                                                                ^
/build/source/.cache/node-gyp/21.0.1/include/node/v8-maybe.h:123:65: error: template argument 1 is invalid
  123 | template <class T, std::enable_if_t<!std::is_lvalue_reference_v<T>>* = nullptr>
      |                                                                 ^
/build/source/.cache/node-gyp/21.0.1/include/node/v8-maybe.h:123:70: error: expected unqualified-id before '=' token
  123 | template <class T, std::enable_if_t<!std::is_lvalue_reference_v<T>>* = nullptr>
      |                                                                      ^
In file included from /build/source/.cache/node-gyp/21.0.1/include/node/v8-object.h:10,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/v8-array-buffer.h:13,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/v8.h:24,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/node.h:69,
                 from ../src/keymapping.cc:6:
/build/source/.cache/node-gyp/21.0.1/include/node/v8-persistent-handle.h:256:44: warning: 'template<class T> struct v8::CopyablePersistentTraits' is deprecated: Use v8::Global instead [-Wdeprecated-declarations]
  256 |   using CopyablePersistent = Persistent<T, CopyablePersistentTraits<T>>;
      |                                            ^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/.cache/node-gyp/21.0.1/include/node/v8-persistent-handle.h:255:48: note: declared here
  255 | struct V8_DEPRECATED("Use v8::Global instead") CopyablePersistentTraits {
      |                                                ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/.cache/node-gyp/21.0.1/include/node/v8.h:62,
                 from /build/source/.cache/node-gyp/21.0.1/include/node/node.h:69,
                 from ../src/keymapping.cc:6:
/build/source/.cache/node-gyp/21.0.1/include/node/v8-wasm.h:192:34: warning: 'Client' is deprecated: Use SetMoreFunctionsCanBeSerializedCallback [-Wdeprecated-declarations]
  192 |   void SetClient(std::shared_ptr<Client> client);
      |                                  ^~~~~~
/build/source/.cache/node-gyp/21.0.1/include/node/v8-wasm.h:137:70: note: declared here
  137 |   class V8_DEPRECATED("Use SetMoreFunctionsCanBeSerializedCallback") Client {
      |                                                                      ^~~~~~
make: *** [keymapping.target.mk:138: Release/obj.target/keymapping/src/keymapping.o] Error 1
make: Leaving directory '/build/source/node_modules/native-keymap/build'
gyp ERR! build error 
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack     at ChildProcess.onExit (/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:201:23)
gyp ERR! stack     at ChildProcess.emit (node:events:513:28)
gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:291:12)
gyp ERR! System Linux 5.15.70
gyp ERR! command "/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/bin/node" "/nix/store/zarkkci85li75a3rk1ssalcr3zvpn2j1-nodejs-18.9.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
gyp ERR! cwd /build/source/node_modules/native-keymap
gyp ERR! node -v v18.9.1
gyp ERR! node-gyp -v v9.1.0
gyp ERR! not ok
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.

[ the build hangs at this point ]

^Cerror: interrupted by the user
```
### expected

with `enablePatch = true` in configure.js

no error from node-gyp

## Notify maintainers

nodejs maintainers
@goibhniu @gilligan @cko @marsam

previous patch author
@olebedev

## Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.11 (Raccoon), 22.11.20220928.c45e994`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(user): `""`
 - channels(root): `"nixpkgs-unstable-e9545762b032559c27d8ec9141ed63ceca1aa1ac"`
 - nixpkgs: `/nix/store/nbxm17anvxq4qfaly40hjpy9cfihizlf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195404

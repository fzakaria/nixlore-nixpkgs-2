From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Tue, 13 Jul 2021 18:48:25 +0000
Message-ID: <130063.c879318709@nixpkgs.nixlore.dev>
In-Reply-To: <130063@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#issuecomment-879318709
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following error occurs on native aarch64:
```
config.status: creating Makefile
config.status: creating builds/Makefile
config.status: creating contrib/Makefile
config.status: creating dist-build/Makefile
config.status: creating libsodium.pc
config.status: creating libsodium-uninstalled.pc
config.status: creating msvc-scripts/Makefile
config.status: creating src/Makefile
config.status: creating src/libsodium/Makefile
config.status: creating src/libsodium/include/Makefile
config.status: creating src/libsodium/include/sodium/version.h
config.status: creating test/default/Makefile
config.status: creating test/Makefile
config.status: executing depfiles commands
config.status: error: in `/nix/store/acnfs2bmzc72qfp9gxvfk0apr781c7dm-node__at_hyperspace_slash_cli-1.5.1/lib/node_modules/@hyperspace/cli/node_modules/sodium-native/libsodium':
config.status: error: Something went wrong bootstrapping makefile fragments
    for automatic dependency tracking.  If GNU make was not used, consider
    re-running the configure script with MAKE="gmake" (or whatever is
    necessary).  You can also try re-running configure with the
    '--disable-dependency-tracking' option to at least be able to build
    the package (albeit without support for automatic dependency tracking).
See `config.log' for more details
/nix/store/acnfs2bmzc72qfp9gxvfk0apr781c7dm-node__at_hyperspace_slash_cli-1.5.1/lib/node_modules/@hyperspace/cli/node_modules/sodium-native/preinstall.js:119
    if (err) throw err
             ^

Error: ./configure exited with 1
    at ChildProcess.<anonymous> (/nix/store/acnfs2bmzc72qfp9gxvfk0apr781c7dm-node__at_hyperspace_slash_cli-1.5.1/lib/node_modules/@hyperspace/cli/node_modules/sodium-native/preinstall.js:149:>
    at ChildProcess.emit (events.js:375:28)
    at Process.ChildProcess._handle.onexit (internal/child_process.js:277:12)
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! sodium-native@3.2.1 install: `node-gyp-build "node preinstall.js" "node postinstall.js"`
npm ERR! Exit status 1
npm ERR! 
npm ERR! Failed at the sodium-native@3.2.1 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /tmp/nix-build-node__at_hyperspace_slash_cli-1.5.1.drv-0/.npm/_logs/2021-07-13T18_36_09_195Z-debug.log
```

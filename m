From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFP: matrix-dimension
Date: Tue, 14 Jul 2020 05:50:57 +0000
Message-ID: <93095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93095
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
A selfhostable Matrix integrations manager.

Useful for setting up bridges in already existing rooms, adding a variety of bots and the possibility for embeds of 3rd-party services. Check the homepage for a detailed list.

All this is functionality that one can currently only get by using the hosted, closed-source `scalar.vector.im` service.

**Metadata**

* homepage URL: https://dimension.t2bot.io/
* source URL: https://github.com/turt2live/matrix-dimension
* license: gpl3
* platforms: linux, darwin

**Remark**

I fail spectactularly at packaging nodejs. In particular I gave node2nix a try with this project and one library called sharp, an image processing library, tries to download it's dependencies during build time.
```
$ git clone https://github.com/turt2live/matrix-dimension.git
$ cd matrix-dimension
$ nix run nixpkgs.nodePackages.node2nix
$ node2nix -i package.json -l package-lock.json 
$ nix-build -A package
[...]
> sharp@0.21.3 install /nix/store/gs53lqqw9b81l8q0mscgal0gj77qghda-node_matrix-dimension-1.0.0/lib/node_modules/matrix-dimension/node_modules/sharp
> (node install/libvips && node install/dll-copy && prebuild-install) || (node-gyp rebuild && node install/dll-copy)

info sharp Downloading https://github.com/lovell/sharp-libvips/releases/download/v8.7.0/libvips-8.7.0-linux-x64.tar.gz
/nix/store/gs53lqqw9b81l8q0mscgal0gj77qghda-node_matrix-dimension-1.0.0/lib/node_modules/matrix-dimension/node_modules/sharp/install/libvips.js:78
          throw err;
          ^

Error: getaddrinfo ENOTFOUND github.com
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (dns.js:66:26) {
  errno: 'ENOTFOUND',
  code: 'ENOTFOUND',
  syscall: 'getaddrinfo',
  hostname: 'github.com'

make: Entering directory '/nix/store/gs53lqqw9b81l8q0mscgal0gj77qghda-node_matrix-dimension-1.0.0/lib/node_modules/matrix-dimension/node_modules/sharp/build'
  TOUCH Release/obj.target/libvips-cpp.stamp
  CXX(target) Release/obj.target/sharp/src/common.o
../src/common.cc:25:10: fatal error: vips/vips8: No such file or directory
   25 | #include <vips/vips8>
      |          ^~~~~~~~~~~~
compilation terminated.
make: *** [sharp.target.mk:134: Release/obj.target/sharp/src/common.o] Error 1
make: Leaving directory '/nix/store/gs53lqqw9b81l8q0mscgal0gj77qghda-node_matrix-dimension-1.0.0/lib/node_modules/matrix-dimension/node_modules/sharp/build'
```
I'm stuck and asking for help.

Poking people already taking part in the matrix ecosystem:
@pacien
@Ralith
@roblabla
@Ekleog
@Ma27
@kampka

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93095

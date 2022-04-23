From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Sat, 23 Apr 2022 13:10:25 +0000
Message-ID: <169343.c1107469659@nixpkgs.nixlore.dev>
In-Reply-To: <169343@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#issuecomment-1107469659
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I am mostly trying to fix the infinity recursion issues that I found with this PR, not fixing all compilations issues because I didn't explore them further.

For example, this is what I got in `master`:

```
$ nix-build -A pkgsStatic.util-linux --show-trace
error: infinite recursion encountered

       at //builtin/derivation.nix:19:19:
       … while evaluating the attribute 'util_linux' of the derivation 'fix-blkdeactivate.patch'

       at /home/thiagoko/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'patches' of the derivation 'lvm2-static-x86_64-unknown-linux-musl-2.02.187'

       at /home/thiagoko/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'cryptsetup-static-x86_64-unknown-linux-musl-2.4.3'

       at /home/thiagoko/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating anonymous lambda

       at /home/thiagoko/Projects/nixpkgs/lib/strings.nix:145:32:

          144|     paths:
          145|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                ^
          146|

       … from call site

       … while evaluating 'makeSearchPath'

       at /home/thiagoko/Projects/nixpkgs/lib/strings.nix:144:5:

          143|     # List of base paths
          144|     paths:
             |     ^
          145|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));

       … from call site

       at /home/thiagoko/Projects/nixpkgs/lib/strings.nix:164:11:

          163|     # List of packages
          164|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |           ^
          165|

       … while evaluating 'makeSearchPathOutput'

       at /home/thiagoko/Projects/nixpkgs/lib/strings.nix:164:5:

          163|     # List of packages
          164|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |     ^
          165|

       … from call site

       at /home/thiagoko/Projects/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:299:24:

          298|         let
          299|           library = "${lib.makeLibraryPath [ dl.pkg ]}/${dl.name}";
             |                        ^
          300|         in

       … while evaluating 'patchDlOpen'

       at /home/thiagoko/Projects/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:297:21:

          296|
          297|       patchDlOpen = dl:
             |                     ^
          298|         let

       … from call site

       … while evaluating 'concatMapStringsSep'

       at /home/thiagoko/Projects/nixpkgs/lib/strings.nix:110:5:

          109|     # List of input strings
          110|     list: concatStringsSep sep (map f list);
             |     ^
          111|

       … from call site

       at /home/thiagoko/Projects/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:326:5:

          325|     # patch all the dlopen calls to contain absolute paths to the libraries
          326|     lib.concatMapStringsSep "\n" patchDlOpen dlopenLibs
             |     ^
          327|   )

       … while evaluating the attribute 'postPatch' of the derivation 'systemd-static-x86_64-unknown-linux-musl-250.4'

       at /home/thiagoko/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'propagatedBuildInputs' of the derivation 'util-linux-static-x86_64-unknown-linux-musl-2.37.4'

       at /home/thiagoko/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let
```

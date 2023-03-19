From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_ejabberd_21.04_=E2=86=92_23.01?=
Date: Sun, 19 Mar 2023 17:15:23 +0000
Message-ID: <222049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222049
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: ejabberd
- Latest released version: 23.01

- Current version on the unstable channel: 21.04
- Current version on the stable/release channel: 21.04

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@svanderburg @abbradar

-----

Note for maintainers: Please tag this issue in your PR.
```diff
diff --git i/pkgs/servers/xmpp/ejabberd/default.nix w/pkgs/servers/xmpp/ejabberd/default.nix
index bec59404103..ed05e1a9087 100644
--- i/pkgs/servers/xmpp/ejabberd/default.nix
+++ w/pkgs/servers/xmpp/ejabberd/default.nix
@@ -22,12 +22,12 @@ let
   ctlpath = lib.makeBinPath [ bash gnused gnugrep coreutils util-linux procps ];
 
 in stdenv.mkDerivation rec {
-  version = "21.04";
+  version = "23.01";
   pname = "ejabberd";
 
   src = fetchurl {
-    url = "https://www.process-one.net/downloads/downloads-action.php?file=/${version}/${pname}-${version}.tgz";
-    sha256 = "09s8mj0dkvp9mxazsqxqqmnl5n2xyi8avx0rzgvqrbl3byanzfzr";
+    url = "https://static.process-one.net/ejabberd/downloads/${version}/${pname}-${version}.tar.gz";
+    sha256 = "1h7ryvk682hyp03czgv21jhqy2fz2gziixw6dfkvh7dzdc1zx0rb";
   };
 
   nativeBuildInputs = [ fakegit makeWrapper ];
```
A simple version bump wasn't sufficient and I didn't look much further into it. The old URL was getting cURL errors, but I see it point directly to `static.*` now. I would upload that patch as a file, but Microsoft GitHub doesn't support that.
```sh-session
$ nix log /nix/store/f48rm72xpdz02pjnj16rvn1xzvkavnj7-ejabberd-deps-23.01.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/a4lkzs4bdvr8pisndifwpg0agh9ald9k-ejabberd-23.01.tar.gz
source root is ejabberd-23.01
setting SOURCE_DATE_EPOCH to timestamp 1673951752 of file ejabberd-23.01/vars.config.in
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/k32c6vzr9g1nln6v0gypz6ar6lqjb63l-bash-5.2-p15/bin/bash deps
make: *** No rule to make target 'deps'.  Stop.
```
Also, in the version on stable, 21.04, `--enable-lua` and `--enable-tools` were flags added but are missing. `--enable-elixir` is also missing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222049

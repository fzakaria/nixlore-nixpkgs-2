From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IntelliJ IDEA Ultimate 2021.1 crashes on startup
Date: Mon, 26 Jul 2021 21:10:10 +0000
Message-ID: <119618.c887028917@nixpkgs.nixlore.dev>
In-Reply-To: <119618@nixpkgs.nixlore.dev>
References: <119618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119618#issuecomment-887028917
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening

```
2021-07-26 23:09:21,999 [   4332]   WARN - openapi.util.io.FileSystemUtil - Unable to load library 'e2p':
libe2p.so: cannot open shared object file: No such file or directory
libe2p.so: cannot open shared object file: No such file or directory
Native library (linux-x86-64/libe2p.so) not found in resource path (/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/bootstrap.jar:/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/util.jar:/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/jdom.jar:/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/log4j.jar:/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/jna.jar)
java.lang.UnsatisfiedLinkError: Unable to load library 'e2p':
libe2p.so: cannot open shared object file: No such file or directory
libe2p.so: cannot open shared object file: No such file or directory
Native library (linux-x86-64/libe2p.so) not found in resource path (/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/bootstrap.jar:/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/util.jar:/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/jdom.jar:/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/log4j.jar:/nix/store/jss9iyl6591rqjh13w178cp9bvhfk1f5-goland-2021.1.3/goland-2021.1.3/lib/jna.jar)
```

I think this https://search.nixos.org/packages?channel=unstable&show=e2fsprogs&from=0&size=50&sort=relevance&query=e2fs has the missing `.so` file but I'm not motivated enough right now to figure out how to patch it, to try.

This patch

```git
diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
index 2e244364dc7..668b536a6e6 100644
--- a/pkgs/applications/editors/jetbrains/common.nix
+++ b/pkgs/applications/editors/jetbrains/common.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, makeDesktopItem, makeWrapper, patchelf, writeText
-, coreutils, gnugrep, which, git, unzip, libsecret, libnotify
+, coreutils, gnugrep, which, git, unzip, libsecret, libnotify, e2fsprogs
 , vmopts ? null
 }:
 
@@ -78,7 +78,7 @@ with stdenv; lib.makeOverridable mkDerivation rec {
       --prefix PATH : "$out/libexec/${name}:${lib.optionalString (stdenv.isDarwin) "${jdk}/jdk/Contents/Home/bin:"}${lib.makeBinPath [ jdk coreutils gnugrep which git ]}" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath ([
         # Some internals want libstdc++.so.6
-        stdenv.cc.cc.lib libsecret
+        stdenv.cc.cc.lib libsecret e2fsprogs
         libnotify
       ] ++ extraLdPath)}" \
       --set JDK_HOME "$jdk" \
```

with 

```shell
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A jetbrains.goland .
$ ./result/bin/goland
```

works for me. I'll create a PR tomorrow and then maybe some other folks can also verify that this solves the problem

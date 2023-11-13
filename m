From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_23.01_=E2=86=92_23.10?=
Date: Mon, 13 Nov 2023 22:25:14 +0000
Message-ID: <257225.c1809233105@nixpkgs.nixlore.dev>
In-Reply-To: <257225@nixpkgs.nixlore.dev>
References: <257225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257225#issuecomment-1809233105
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest change didn't bump the FOD hash.

This PR has two possible paths forward, either (1) update the FOD hash and speedmerge it before whatever upstream makes the hash unstable changes, or (2) locate the source of the hash instability.

To avoid (1) i propose the following:
```patch
diff --git a/pkgs/servers/xmpp/ejabberd/default.nix b/pkgs/servers/xmpp/ejabberd/default.nix
index 726cd2bfdf0e..f0a39625c0ff 100644
--- a/pkgs/servers/xmpp/ejabberd/default.nix
+++ b/pkgs/servers/xmpp/ejabberd/default.nix
@@ -30,6 +30,7 @@ in stdenv.mkDerivation rec {
   src = fetchurl {
     url = "https://www.process-one.net/downloads/downloads-action.php?file=/${version}/ejabberd-${version}.tar.gz";
     hash = "sha256-DW5/DYLZHNqJ4lddmag1B0E9ov/eObIVGASUeioPolg=";
+    # remember to update the deps FOD hash and its pinned ejabberd-po commit
   };
 
   passthru.tests = {
@@ -41,6 +42,15 @@ in stdenv.mkDerivation rec {
 
     inherit src version;
 
+    # pin ejabberd-po dep
+    # update: curl -L api.github.com/repos/processone/ejabberd-po/branches/main | jq  .commit.sha -r
+    postPatch = ''
+      substituteInPlace rebar.config \
+        --replace \
+          '{git, "https://github.com/processone/ejabberd-po", {branch, "main"}}' \
+          '{git, "https://github.com/processone/ejabberd-po", {tag, "26d6463386588d39f07027dabff3cb8dd938bf6b"}}'
+    '';
+
     configureFlags = [ "--enable-all" "--with-sqlite3=${sqlite.dev}" ];
 
     nativeBuildInputs = [
@@ -60,7 +70,7 @@ in stdenv.mkDerivation rec {
           rm -rf .git .github
         )
       done
-      # not a typo; comes from rebar
+      # not a typo; comes from 'make deps'
       rm deps/.got
 
       cp -r deps $out
@@ -73,7 +83,7 @@ in stdenv.mkDerivation rec {
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-v/0lK+7Pt0F33ZU2mQIoUH9JHHeL5WdtbxiRIjqq0QM=";
+    outputHash = "sha256-HrLu3wTF+cUxpGX0yK3nbB57SRM2ND3Crlxs5/8FIwI=";
   };
 
   configureFlags = [
```

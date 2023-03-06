From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use outputDoc = "devdoc" instead of moveToOutput
Date: Mon, 06 Mar 2023 14:12:19 +0000
Message-ID: <187042.c1456209801@nixpkgs.nixlore.dev>
In-Reply-To: <187042@nixpkgs.nixlore.dev>
References: <187042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187042#issuecomment-1456209801
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tester
```diff
diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
index efac3690851..40bde74da80 100644
--- a/pkgs/development/libraries/json-glib/default.nix
+++ b/pkgs/development/libraries/json-glib/default.nix
@@ -69,14 +69,17 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   postFixup = ''
-    # Move developer documentation to devdoc output.
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    if [[ -d "$out/share/doc" ]]; then
-        find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
-          | while IFS= read -r -d ''' file; do
-            moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
-        done
-    fi
+    set -x
+
+    for output in $(getAllOutputNames); do
+        if [ -d "''${!output}/share/doc" ]; then
+            while IFS= read -r -d $'\0' path; do
+                local dirpath="$(dirname "$path")"
+                moveToOutput "''${dirpath#"''${!output}/"}" "''${!outputDevdoc}"
+            done <  <(find "''${!output}/share/doc" -type f -name "*devhelp*" -print0)
+        fi
+    done
+    set +x
   '';
 
   passthru = {
```
```
json-glib> +++++ readlink -m /nix/store/7bbmkfpf1i6c9hcf05xdzwvivzi53kwg-json-glib-1.6.6/share/doc/..
json-glib> ++++ rmdir -p --ignore-fail-on-non-empty /nix/store/7bbmkfpf1i6c9hcf05xdzwvivzi53kwg-json-glib-1.6.6/share
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' /nix/store/4xjhhssbryvmkasciarr70sq7g3zxw1j-json-glib-1.6.6-dev = /nix/store/mijb7grfsnxwf4s9m0jhvx0
46kgs5c3n-json-glib-1.6.6-devdoc ']'
json-glib> ++++ local srcPath
json-glib> ++++ for srcPath in "${!output}"/$patt
json-glib> ++++ '[' '!' -e /nix/store/4xjhhssbryvmkasciarr70sq7g3zxw1j-json-glib-1.6.6-dev/share/doc/json-glib-1.0 ']'
json-glib> ++++ '[' '!' -L /nix/store/4xjhhssbryvmkasciarr70sq7g3zxw1j-json-glib-1.6.6-dev/share/doc/json-glib-1.0 ']'
json-glib> ++++ continue
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' /nix/store/mijb7grfsnxwf4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc = /nix/store/mijb7grfsnxwf4s9m0jh
vx046kgs5c3n-json-glib-1.6.6-devdoc ']'
json-glib> ++++ continue
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' /nix/store/5r46hdaxy8v1rng5a05fid8bb3yyvdll-json-glib-1.6.6-installedTests = /nix/store/mijb7grfsnxw
f4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc ']'
json-glib> ++++ local srcPath
json-glib> ++++ for srcPath in "${!output}"/$patt
json-glib> ++++ '[' '!' -e /nix/store/5r46hdaxy8v1rng5a05fid8bb3yyvdll-json-glib-1.6.6-installedTests/share/doc/json-gli
b-1.0 ']'
json-glib> ++++ '[' '!' -L /nix/store/5r46hdaxy8v1rng5a05fid8bb3yyvdll-json-glib-1.6.6-installedTests/share/doc/json-gli
b-1.0 ']'
json-glib> ++++ continue
json-glib> ++++ IFS=
json-glib> ++++ read -r -d '' path
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' -d /nix/store/4xjhhssbryvmkasciarr70sq7g3zxw1j-json-glib-1.6.6-dev/share/doc ']'
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' -d /nix/store/mijb7grfsnxwf4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc/share/doc ']'
json-glib> ++++ IFS=
json-glib> ++++ read -r -d '' path
json-glib> +++++ find /nix/store/mijb7grfsnxwf4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc/share/doc -type f -name '*devhe
lp*' -print0
json-glib> +++++ dirname /nix/store/mijb7grfsnxwf4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc/share/doc/json-glib-1.0/json
-glib-1.0.devhelp2
json-glib> ++++ local dirpath=/nix/store/mijb7grfsnxwf4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc/share/doc/json-glib-1.0
json-glib> ++++ moveToOutput share/doc/json-glib-1.0 /nix/store/mijb7grfsnxwf4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc
json-glib> ++++ local patt=share/doc/json-glib-1.0
json-glib> ++++ local dstOut=/nix/store/mijb7grfsnxwf4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc
json-glib> ++++ local output
json-glib> +++++ getAllOutputNames
json-glib> +++++ '[' -n '' ']'
json-glib> +++++ echo 'out dev devdoc installedTests'
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' /nix/store/7bbmkfpf1i6c9hcf05xdzwvivzi53kwg-json-glib-1.6.6 = /nix/store/mijb7grfsnxwf4s9m0jhvx046kg
s5c3n-json-glib-1.6.6-devdoc ']'
json-glib> ++++ local srcPath
json-glib> ++++ for srcPath in "${!output}"/$patt
json-glib> ++++ '[' '!' -e /nix/store/7bbmkfpf1i6c9hcf05xdzwvivzi53kwg-json-glib-1.6.6/share/doc/json-glib-1.0 ']'
json-glib> ++++ '[' '!' -L /nix/store/7bbmkfpf1i6c9hcf05xdzwvivzi53kwg-json-glib-1.6.6/share/doc/json-glib-1.0 ']'
json-glib> ++++ continue
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' /nix/store/4xjhhssbryvmkasciarr70sq7g3zxw1j-json-glib-1.6.6-dev = /nix/store/mijb7grfsnxwf4s9m0jhvx0
46kgs5c3n-json-glib-1.6.6-devdoc ']'
json-glib> ++++ local srcPath
json-glib> ++++ for srcPath in "${!output}"/$patt
json-glib> ++++ '[' '!' -e /nix/store/4xjhhssbryvmkasciarr70sq7g3zxw1j-json-glib-1.6.6-dev/share/doc/json-glib-1.0 ']'
json-glib> ++++ '[' '!' -L /nix/store/4xjhhssbryvmkasciarr70sq7g3zxw1j-json-glib-1.6.6-dev/share/doc/json-glib-1.0 ']'
json-glib> ++++ continue
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' /nix/store/mijb7grfsnxwf4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc = /nix/store/mijb7grfsnxwf4s9m0jh
vx046kgs5c3n-json-glib-1.6.6-devdoc ']'
json-glib> ++++ continue
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' /nix/store/5r46hdaxy8v1rng5a05fid8bb3yyvdll-json-glib-1.6.6-installedTests = /nix/store/mijb7grfsnxw
f4s9m0jhvx046kgs5c3n-json-glib-1.6.6-devdoc ']'
json-glib> ++++ local srcPath
json-glib> ++++ for srcPath in "${!output}"/$patt
json-glib> ++++ '[' '!' -e /nix/store/5r46hdaxy8v1rng5a05fid8bb3yyvdll-json-glib-1.6.6-installedTests/share/doc/json-gli
b-1.0 ']'
json-glib> ++++ '[' '!' -L /nix/store/5r46hdaxy8v1rng5a05fid8bb3yyvdll-json-glib-1.6.6-installedTests/share/doc/json-gli
b-1.0 ']'
json-glib> ++++ continue
json-glib> ++++ IFS=
json-glib> ++++ read -r -d '' path
json-glib> ++++ for output in $(getAllOutputNames)
json-glib> ++++ '[' -d /nix/store/5r46hdaxy8v1rng5a05fid8bb3yyvdll-json-glib-1.6.6-installedTests/share/doc ']'
json-glib> ++++ set +x
```

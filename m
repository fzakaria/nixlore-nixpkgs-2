From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vscode-with-extensions: avoid repeated mounts with repeated vscode executions
Date: Sat, 18 Dec 2021 17:06:52 +0000
Message-ID: <151219.patch.e16593e5a2c3@nixpkgs.nixlore.dev>
In-Reply-To: <151219@nixpkgs.nixlore.dev>
References: <151219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151219/commits/e16593e5a2c3b27386554bac24f356ce124add60
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/with-extensions.nix          | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index cbbc47293167..2dfbeb1e9ea4 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -86,11 +86,18 @@ stdenvNoCC.mkDerivation rec {
         if allowUserExtensions then ''
           homeExt="$HOME/${extensionHomePath}"
           mkdir -p "$homeExt"
-          extensionsDir="$(mktemp -dp ''${XDG_RUNTIME_DIR:-''${TEMPDIR:-/tmp}})"
-          ${mergerfs}/bin/mergerfs \
-            -o use_ino,cache.files=partial,dropcacheonclose=true,category.create=mfs \
-            "${combinedExtensionsDrv}=RO:$homeExt=RW" "$extensionsDir" \
-            || ${setExtDir}
+          # assume the store path is unique enough
+          # that it can replace a tmpdir suffix
+          extensionsDir="''${XDG_RUNTIME_DIR:-''${TEMPDIR:-/tmp}}/codeExts${combinedExtensionsDrv}"
+          # avoid remounting after closing and reopening vscode
+          if ! (mount | grep "$extensionsDir" > /dev/null)
+          then
+            mkdir -p $extensionsDir
+            ${mergerfs}/bin/mergerfs \
+              -o use_ino,cache.files=partial,dropcacheonclose=true,category.create=mfs \
+              "${combinedExtensionsDrv}=RO:$homeExt=RW" "$extensionsDir" || \
+              ${setExtDir}
+          fi
       '' else setExtDir)}" "$o"
       echo exec "$vscode/$1" '--extensions-dir $extensionsDir "$@"' >> "$o"
     )

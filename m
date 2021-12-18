From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] vscode-with-extensions: fixing XDG_RUNTIME fallback, use mountpoint command
Date: Sat, 18 Dec 2021 17:06:54 +0000
Message-ID: <151219.patch.392b36e95685@nixpkgs.nixlore.dev>
In-Reply-To: <151219@nixpkgs.nixlore.dev>
References: <151219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151219/commits/392b36e95685fae623eeb1a8437be7136b0830e8
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/with-extensions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index a8ae8352e3e2..24c36ed48aa7 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -89,9 +89,9 @@ stdenvNoCC.mkDerivation rec {
     homeExt="''${VSCODE_EXTENSIONS:-$HOME/${extensionHomePath}}"
     mkdir -p "$homeExt"
     # assume $out is unique enough it can replace a tmpdir suffix
-    export VSCODE_EXTENSIONS="''${XDG_RUNTIME_DIR:-''${TEMPDIR:-/tmp}/$PID}@out@"
+    export VSCODE_EXTENSIONS="''${XDG_RUNTIME_DIR:-''${TEMPDIR:-/tmp}/$UID}@out@"
     # avoid remounting after closing and reopening vscode
-    if ! (mount | grep "$VSCODE_EXTENSIONS" > /dev/null)
+    if ! mountpoint -q "$VSCODE_EXTENSIONS"
     then
       mkdir -p "$VSCODE_EXTENSIONS"
       ${mergerfs}/bin/mergerfs \

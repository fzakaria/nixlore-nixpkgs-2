From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/sane: don't disable partially matching backends
Date: Fri, 09 Jun 2023 15:56:49 +0000
Message-ID: <236869.patch.7cd54c285f10@nixpkgs.nixlore.dev>
In-Reply-To: <236869@nixpkgs.nixlore.dev>
References: <236869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236869/commits/7cd54c285f1091701608c19f97f4ac0a4c570e5a
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous implementation using `substituteInPlace` could accidentally
disable backends, whose name contained a substring of the backend to be
disabled (e.g. `ricoh` vs `ricoh2`).

Since `substituteInPlace` doesn't allow to use matching patterns, which
would allow to match for full names by extending the match to the newline,
`sed` (also part of `stdenv`) had to be used instead.
---
 pkgs/applications/graphics/sane/config.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
index 8c7b94faca6c..a27a40226644 100644
--- a/pkgs/applications/graphics/sane/config.nix
+++ b/pkgs/applications/graphics/sane/config.nix
@@ -28,9 +28,12 @@ installSanePath = path: ''
         done
       fi
     '';
+    # don't use `substituteInPlace`, since it struggles to escape patterns like '${backend}[[:cntrl:]]'
+    # or '${backend}[$"\n"]' which is required here, since otherwise partial matches might disable
+    # other backends as well (e.g. `ricoh` vs `ricoh2`)
     disableBackend = backend: ''
-      grep -q '${backend}' $out/etc/sane.d/dll.conf || { echo '${backend} is not a default plugin in $SANE_CONFIG_DIR/dll.conf'; exit 1; }
-      substituteInPlace $out/etc/sane.d/dll.conf --replace '${backend}' '# ${backend} disabled in nixos config'
+      grep -q -E '^#?${backend}$' $out/etc/sane.d/dll.conf || { echo '"${backend}" is not a default plugin in $SANE_CONFIG_DIR/dll.conf that could be disabled'; exit 1; }
+      sed -i 's/^${backend}$/#${backend} # disabled by NixOS config/g' $out/etc/sane.d/dll.conf
     '';
 in
 stdenv.mkDerivation {

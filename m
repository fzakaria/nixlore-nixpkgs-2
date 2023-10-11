From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csh: init at 20230828
Date: Wed, 11 Oct 2023 15:53:04 +0000
Message-ID: <260470.patch.9fbcba221289@nixpkgs.nixlore.dev>
In-Reply-To: <260470@nixpkgs.nixlore.dev>
References: <260470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260470/commits/9fbcba221289085b9e188bf62f3cec40aec22b73
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/cs/csh/package.nix | 64 +++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/cs/csh/package.nix

diff --git a/pkgs/by-name/cs/csh/package.nix b/pkgs/by-name/cs/csh/package.nix
new file mode 100644
index 000000000000..eeb5fd56bc69
--- /dev/null
+++ b/pkgs/by-name/cs/csh/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  libbsd,
+}: let
+  inherit (stdenvNoCC.hostPlatform) system;
+  selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+in
+  stdenvNoCC.mkDerivation (finalAttrs: {
+    pname = "csh";
+    version = "20230828";
+
+    src = fetchurl {
+      url = selectSystem {
+        "aarch64-linux" = "http://deb.debian.org/debian/pool/main/c/csh/csh_${finalAttrs.version}-1_arm64.deb";
+        "x86_64-linux" = "http://deb.debian.org/debian/pool/main/c/csh/csh_${finalAttrs.version}-1_amd64.deb";
+      };
+      hash = selectSystem {
+        "aarch64-linux" = "sha256-Dax671mBzu+vNOSy6qXkMz3vpBA/fDrgEDZEZ35WkD0=";
+        "x86_64-linux" = "sha256-x5nxdSzjKZoIMyj0ObxKpvmvaqszsMoYRfHShcc3znM=";
+      };
+    };
+
+    unpackPhase = ''
+      runHook preUnpack
+      ar x $src
+      tar xf data.tar.xz
+      rm control.tar.xz data.tar.xz debian-binary
+      runHook postUnpack
+    '';
+
+    nativeBuildInputs = [
+      libbsd
+      autoPatchelfHook
+    ];
+
+    installPhase = ''
+      mkdir -p "$out"/bin/
+      cp bin/bsd-csh $out/bin/csh
+    '';
+
+    meta = with lib; {
+      description = "Shell with C-like syntax";
+      longDescription = ''
+        The C shell was originally written at UCB to overcome limitations in the
+        Bourne shell. Its flexibility and comfort (at that time) quickly made it
+        the shell of choice until more advanced shells like ksh, bash, zsh or tcsh
+        appeared. Most of the latter incorporate features original to csh.
+
+        This package is based on current OpenBSD sources (as mirrored through
+        debian).
+      '';
+      license = licenses.bsd3;
+      maintainers = [maintainers.cafkafk];
+      mainProgram = "csh";
+      platforms = ["aarch64-linux" "x86_64-linux"];
+    };
+
+    passthru = {
+      shellPath = "/bin/csh";
+    };
+  })

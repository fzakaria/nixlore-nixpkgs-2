From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh-histdb: init at unstable-2022-01-18
Date: Tue, 12 Sep 2023 04:18:11 +0000
Message-ID: <254662.patch.e1f67da82f65@nixpkgs.nixlore.dev>
In-Reply-To: <254662@nixpkgs.nixlore.dev>
References: <254662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254662/commits/e1f67da82f65e1e5f09444c755125eef0a0a9858
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-histdb/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsh-histdb/package.nix

diff --git a/pkgs/by-name/zs/zsh-histdb/package.nix b/pkgs/by-name/zs/zsh-histdb/package.nix
new file mode 100644
index 000000000000..7604779aea39
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-histdb/package.nix
@@ -0,0 +1,37 @@
+{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, zsh, sqlite }:
+
+stdenvNoCC.mkDerivation {
+  pname = "zsh-histdb";
+  version = "unstable-2022-01-18";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = fetchFromGitHub {
+    owner = "larkery";
+    repo = "zsh-histdb";
+    rev = "30797f0c50c31c8d8de32386970c5d480e5ab35d";
+    hash = "sha256-PQIFF8kz+baqmZWiSr+wc4EleZ/KD8Y+lxW2NT35/bg=";
+  };
+
+  installPhase = let
+    deps_path = lib.makeBinPath [
+      zsh
+      sqlite
+    ];
+  in ''
+    runHook preInstall
+
+    install -Dt $out/share/zsh-histdb/ sqlite-history.zsh histdb-interactive.zsh
+    wrapProgram $out/share/zsh-histdb/sqlite-history.zsh --set PATH ${deps_path}
+    wrapProgram $out/share/zsh-histdb/histdb-interactive.zsh --set PATH ${deps_path}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A slightly better history for zsh";
+    homepage = "https://github.com/larkery/zsh-histdb";
+    license = licenses.mit;
+    maintainers = with maintainers; [ luochen1990 ];
+  };
+}

From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetrio-plus-desktop: init at 0.23.13
Date: Thu, 17 Nov 2022 05:25:05 +0000
Message-ID: <201596.patch.01d97d00546c@nixpkgs.nixlore.dev>
In-Reply-To: <201596@nixpkgs.nixlore.dev>
References: <201596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201596/commits/01d97d00546cee6f31719cad331a9c02b57ebb66
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tetrio-desktop/plus.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/games/tetrio-desktop/plus.nix

diff --git a/pkgs/games/tetrio-desktop/plus.nix b/pkgs/games/tetrio-desktop/plus.nix
new file mode 100644
index 000000000000..50551ef42ae3
--- /dev/null
+++ b/pkgs/games/tetrio-desktop/plus.nix
@@ -0,0 +1,29 @@
+{ fetchzip
+, tetrio-desktop
+, lib
+}:
+
+let
+  version = "0.23.13";
+  patchedAsar = fetchzip {
+    url = "https://gitlab.com/UniQMG/tetrio-plus/uploads/a9647feffc484304ee49c4d3fd4ce718/tetrio-plus_0.23.13_app.asar.zip";
+    sha256 = "sha256-NSOVZjm4hDXH3f0gFG8ijLmdUTyMRFYGhxpwysoYIVg=";
+  };
+in tetrio-desktop.overrideAttrs (old: {
+  pname = "tetrio-plus-desktop";
+  version = old.version + "+${version}";
+
+  installPhase = old.installPhase + ''
+    cp ${patchedAsar}/app.asar $out/opt/TETR.IO/resources
+  '';
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/UniQMG/tetrio-plus";
+    downloadPage = "https://gitlab.com/UniQMG/tetrio-plus/-/releases";
+    description = "TETR.IO PLUS desktop client";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ Enzime ];
+    mainProgram = "tetrio-desktop";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6159e380fd98..6d118489df73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34485,6 +34485,8 @@ with pkgs;
 
   tetrio-desktop = callPackage ../games/tetrio-desktop { };
 
+  tetrio-plus-desktop = callPackage ../games/tetrio-desktop/plus.nix { };
+
   tr-patcher = callPackage ../games/tr-patcher { };
 
   tes3cmd = callPackage ../games/tes3cmd { };

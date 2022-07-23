From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc-cli: init at v1.0
Date: Sat, 23 Jul 2022 12:02:44 +0000
Message-ID: <182571.patch.778a5c2499b4@nixpkgs.nixlore.dev>
In-Reply-To: <182571@nixpkgs.nixlore.dev>
References: <182571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182571/commits/778a5c2499b4bd622ea6128d5c625e96b2b27aa2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/hedgedoc-cli/default.nix | 40 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/admin/hedgedoc-cli/default.nix

diff --git a/pkgs/tools/admin/hedgedoc-cli/default.nix b/pkgs/tools/admin/hedgedoc-cli/default.nix
new file mode 100644
index 000000000000..8f68e50ebcf8
--- /dev/null
+++ b/pkgs/tools/admin/hedgedoc-cli/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitHub, wget, jq, curl }:
+
+let
+  version = "1.0";
+in
+stdenv.mkDerivation {
+  pname = "hedgedoc-cli";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "hedgedoc";
+    repo = "cli";
+    rev = "v${version}";
+    sha256 = "uz+lkRRUTRr8WR295esNEbgjlZ/Em7mBk6Nx0BWLfg4=";
+  };
+
+  buildInputs = [
+    wget
+    jq
+    curl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0755 -t $out/bin $src/bin/codimd
+    ln -s $out/bin/codimd $out/bin/hedgedoc-cli
+    runHook postInstall
+  '';
+
+  checkPhase = ''
+    hedgedoc-cli help
+  '';
+
+  meta = with lib; {
+    description = "Hedgedoc CLI";
+    homepage = "https://github.com/hedgedoc/cli";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66110b22d9a6..e1e049ca7ca8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27646,6 +27646,8 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
+  hedgedoc-cli = callPackage ../tools/admin/hedgedoc-cli { };
+
   heimer = libsForQt5.callPackage ../applications/misc/heimer { };
 
   hello = callPackage ../applications/misc/hello { };

From: "ZerataX" <mail@zera.tax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] vscode-extensions.b4dm4n.nixpkgs-fmt: init at 0.0.1
Date: Fri, 27 Nov 2020 00:19:54 +0000
Message-ID: <105100.patch.eced22a9093e@nixpkgs.nixlore.dev>
In-Reply-To: <105100@nixpkgs.nixlore.dev>
References: <105100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105100/commits/eced22a9093e601ae37fec01fc07d5d972ab9aba
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix       |  2 ++
 .../vscode-extensions/nixpkgs-fmt/default.nix | 32 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/misc/vscode-extensions/nixpkgs-fmt/default.nix

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index bc00f82f19b7..f0ec1f13b15e 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -25,6 +25,8 @@ let
         };
       };
 
+      b4dm4n.nixpkgs-fmt  = callPackage ./nixpkgs-fmt {};
+
       bbenoist.Nix = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "Nix";
diff --git a/pkgs/misc/vscode-extensions/nixpkgs-fmt/default.nix b/pkgs/misc/vscode-extensions/nixpkgs-fmt/default.nix
new file mode 100644
index 000000000000..abbfc4c0aa83
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/nixpkgs-fmt/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, jq, nixpkgs-fmt, vscode-utils}:
+
+let
+  inherit (vscode-utils) buildVscodeMarketplaceExtension;
+in
+buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "nixpkgs-fmt";
+    publisher = "B4dM4n";
+    version = "0.0.1";
+    sha256 = "bf3da4537e81d7190b722d90c0ba65fd204485f49696d203275afb4a8ac772bf";
+  };
+
+  nativeBuildInputs = [
+    jq
+  ];
+
+  preInstall = ''
+    jq '.contributes.configuration.properties."nixpkgs-fmt.path".default = $s' \
+      --arg s "${nixpkgs-fmt}/bin/nixpkgs-fmt" \
+      package.json >package.json.new
+    mv package.json.new package.json
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Format nix files with nixpkgs-fmt";
+    homepage = "https://github.com/B4dM4n/vscode-nixpkgs-fmt";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zeratax ];
+  };
+}

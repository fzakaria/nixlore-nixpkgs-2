From: "Trouble-Truffle" <perigordtruffle7318@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fennel-language-server: init at 2022-10-26
Date: Thu, 05 Jan 2023 14:21:01 +0000
Message-ID: <209173.patch.af86a95127fa@nixpkgs.nixlore.dev>
In-Reply-To: <209173@nixpkgs.nixlore.dev>
References: <209173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209173/commits/af86a95127fa5e602ec0fe82fea2c80985f11060
X-GitHub-Login: Kaisia-Estrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/fennel-language-server/default.nix  | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/fennel-language-server/default.nix

diff --git a/pkgs/development/tools/fennel-language-server/default.nix b/pkgs/development/tools/fennel-language-server/default.nix
new file mode 100644
index 000000000000..f84922b4701f
--- /dev/null
+++ b/pkgs/development/tools/fennel-language-server/default.nix
@@ -0,0 +1,24 @@
+{lib
+,rustPlatform
+,fetchFromGitHub
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "fennel-language-server";
+  version = "2022-10-26";
+
+  src = fetchFromGitHub {
+    owner = "rydesun";
+    repo = pname;
+    rev = "e97098400910263cccc7aa826651e1b6745492ee";
+    sha256 = "sha256-AwNJsTwiFjQx24iJgwtVffpi+VmfudxvhSSykE0rYYM=";
+  };
+  cargoSha256 = "sha256-6sA2iI6ANrYo63OH9UhunUZRC1/262h4EbGvDDkgKiQ=";
+
+  meta = with lib; {
+    description = "Fennel language server protocol (LSP) support";
+    homepage = "https://github.com/rydesun/fennel-language-server";
+    platforms = rustPlatform.rust.rustc.meta.platforms;
+    license = with licenses; [mit];
+    maintainers = with maintainers; [ perigord ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9df56d2890b7..9c2324338bb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7065,6 +7065,8 @@ with pkgs;
 
   ferm = callPackage ../tools/networking/ferm { };
 
+  fennel = callPackage ../development/tools/fennel-language-server { };
+
   feroxbuster = callPackage ../tools/security/feroxbuster {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

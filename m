From: "EvanPiro" <dev.evanpiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] try making fork build
Date: Thu, 19 Jan 2023 14:09:22 +0000
Message-ID: <211587.patch.2971b52245da@nixpkgs.nixlore.dev>
In-Reply-To: <211587@nixpkgs.nixlore.dev>
References: <211587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211587/commits/2971b52245daa3790c1237700f127a3459c1bd91
X-GitHub-Login: EvanPiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/foundry/default.nix | 23 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/foundry/default.nix

diff --git a/pkgs/development/tools/foundry/default.nix b/pkgs/development/tools/foundry/default.nix
new file mode 100644
index 000000000000..e68793e0d059
--- /dev/null
+++ b/pkgs/development/tools/foundry/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "foundry";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "EvanPiro";
+    repo = pname;
+    rev = "a3eeca23a139fded8e0ffa87615a3570c1d96c16";
+    hash = "sha256-XdT1KBl/VqUPg9Hl6XCP0aIHw7NZSfVbTNOisdfztx4=";
+  };
+
+  # cargoSha256 = lib.fakeSha256;
+  cargoSha256 = "sha256-k8D6jrGyFF4Cnl7HEvWsbHCcxdyfZTpzvfcbL3OFBJc=";
+
+  meta = with lib; {
+    description = "Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.";
+    homepage = "https://github.com/EvanPiro/foundry";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 354fa60ea1e9..a0f0c92d3687 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6660,6 +6660,8 @@ with pkgs;
 
   evtx = callPackage ../tools/security/evtx { };
 
+  foundry = callPackage ../development/tools/foundry { };
+
   luckybackup = libsForQt5.callPackage ../tools/backup/luckybackup {
     ssh = openssh;
   };

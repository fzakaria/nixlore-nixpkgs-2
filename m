From: "Luke Cycon" <luke@lukecycon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-ht: init at 0.4.0
Date: Sun, 07 Feb 2021 00:04:13 +0000
Message-ID: <112242.patch.1fa0ecf88646@nixpkgs.nixlore.dev>
In-Reply-To: <112242@nixpkgs.nixlore.dev>
References: <112242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112242/commits/1fa0ecf8864632fc7e4005aabe0a0be4987d093d
X-GitHub-Login: lcycon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  6 +++++
 pkgs/tools/networking/rust-ht/default.nix | 28 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/networking/rust-ht/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7c4a0692962a..a7f7faea8991 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5138,6 +5138,12 @@
     githubId = 45168934;
     name = "Louis Blin";
   };
+  lcycon = {
+    email = "luke@lukecycon.com";
+    github = "lcycon";
+    githubId = 471773;
+    name = "Luke Cycon";
+  };
   lucc = {
     email = "lucc+nix@posteo.de";
     github = "lucc";
diff --git a/pkgs/tools/networking/rust-ht/default.nix b/pkgs/tools/networking/rust-ht/default.nix
new file mode 100644
index 000000000000..dac3ff9c38e7
--- /dev/null
+++ b/pkgs/tools/networking/rust-ht/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, nixosTests
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ht";
+  version = "v0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "ducaale";
+    repo = pname;
+    rev = version;
+    sha256 = "0w5wqxrjdl3c3gmf3gzwsglsbg11vla3g3rl7jccs2ppiblihgld";
+  };
+
+  cargoSha256 = "1zd2vpbh9sivb34pp8zyj4533zh42ra5k0jw9cjz749k7119ny12";
+
+  passthru.tests = { inherit (nixosTests) ht; };
+
+  meta = with lib; {
+    description = "Yet another HTTPie clone in Rust";
+    homepage = "https://github.com/ducaale/ht";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ lcycon ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1bf3fd5e4b93..833b30e70d50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2716,6 +2716,8 @@ in
 
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
+  rust-ht = callPackage ../tools/networking/rust-ht { };
+
   ryujinx = callPackage ../misc/emulators/ryujinx { };
 
   scour = with python3Packages; toPythonApplication scour;

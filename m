From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veryl: init at 0.5.5
Date: Mon, 03 Jul 2023 01:22:01 +0000
Message-ID: <241198.patch.a72bc4ec4492@nixpkgs.nixlore.dev>
In-Reply-To: <241198@nixpkgs.nixlore.dev>
References: <241198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241198/commits/a72bc4ec4492d8a028906c0091f4f229fccd78e4
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 pkgs/development/compilers/veryl/default.nix | 24 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/compilers/veryl/default.nix

diff --git a/pkgs/development/compilers/veryl/default.nix b/pkgs/development/compilers/veryl/default.nix
new file mode 100644
index 000000000000..7ea7e9630c53
--- /dev/null
+++ b/pkgs/development/compilers/veryl/default.nix
@@ -0,0 +1,24 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "veryl";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "dalance";
+    repo = pname;
+    rev = "veryl-v${version}";
+    hash = "sha256-lTDJNtaNd+tY+HXyuja0eeY6ubNmuZ85mHYKRHlyR34=";
+  };
+
+  cargoHash = "sha256-xBeQA+18ox+yjKoCypSsebVwypHZNh6SYDJP8QwBhBY=";
+
+  doCheck = false; # Impure due to file I/O
+
+  meta = with lib; {
+    description = "A modern hardware description language";
+    homepage = "https://github.com/dalance/veryl";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ omasanori ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 349ba804223e..d722481ecc16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13775,6 +13775,8 @@ with pkgs;
 
   versus = callPackage ../applications/networking/versus { };
 
+  veryl = callPackage ../development/compilers/veryl { };
+
   vexctl = callPackage ../tools/security/vexctl { };
 
   vgrep = callPackage ../tools/text/vgrep { };

From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-make: init at 0.6.0
Date: Fri, 18 Aug 2023 19:45:29 +0000
Message-ID: <250019.patch.165695cee4ec@nixpkgs.nixlore.dev>
In-Reply-To: <250019@nixpkgs.nixlore.dev>
References: <250019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250019/commits/165695cee4ec49878f2c4c02879f2abc8ff0681e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: figsoda <figsoda@pm.me>
---
 pkgs/shells/fzf-make/default.nix | 40 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/shells/fzf-make/default.nix

diff --git a/pkgs/shells/fzf-make/default.nix b/pkgs/shells/fzf-make/default.nix
new file mode 100644
index 000000000000..6f6f2bd59daf
--- /dev/null
+++ b/pkgs/shells/fzf-make/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, bat
+, rustPlatform
+, fetchFromGitHub
+, makeBinaryWrapper
+, gnumake
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "fzf-make";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "kyu08";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Rpz10sHu/pzy/WX1yj0N78gVaw0fO8D92TSdtkmL/MU=";
+  };
+
+  cargoHash = "sha256-vy1LJciZMwMo0gxoEtfgESYnUPRhbpnyvciRZHk1Oao=";
+  buildInputs = [ bat ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/fzf-make \
+      --suffix PATH : ${lib.makeBinPath [ gnumake ]}
+  '';
+
+  meta = with lib; {
+    description = "Fuzzy finder for Makefile";
+    homepage = "https://github.com/kyu08/fzf-make";
+    license = [ licenses.mit ];
+    maintainers = with maintainers; [ sigmanificient figsoda ];
+    platforms = platforms.unix;
+    mainProgram = pname;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c96f5270196..e9d35a3eca3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5367,6 +5367,8 @@ with pkgs;
 
   fzf-obc = callPackage ../shells/bash/fzf-obc { };
 
+  fzf-make = callPackage ../shells/fzf-make { };
+
   fzf-zsh = callPackage ../shells/zsh/fzf-zsh { };
 
   fzy = callPackage ../tools/misc/fzy { };

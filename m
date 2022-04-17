From: "papojari" <papojari-git.ovoid@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux-thumbs: init at 0.7.1
Date: Sun, 17 Apr 2022 11:20:03 +0000
Message-ID: <169042.patch.831fe7ac6f8d@nixpkgs.nixlore.dev>
In-Reply-To: <169042@nixpkgs.nixlore.dev>
References: <169042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169042/commits/831fe7ac6f8d4654df19335face959e306d2ccc4
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inputmethods/tmux-thumbs/default.nix      | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/tmux-thumbs/default.nix

diff --git a/pkgs/tools/inputmethods/tmux-thumbs/default.nix b/pkgs/tools/inputmethods/tmux-thumbs/default.nix
new file mode 100644
index 000000000000..ae9c3e0636fe
--- /dev/null
+++ b/pkgs/tools/inputmethods/tmux-thumbs/default.nix
@@ -0,0 +1,22 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tmux-thumbs";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "fcsonline";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-PH1nscmVhxJFupS7dlbOb+qEwG/Pa/2P6XFIbR/cfaQ=";
+  };
+
+  cargoSha256 = "sha256-HzuNwN1KI8shDeF56qJZk6hmU2XS11x6d7YY3Q2W9c8=";
+
+  meta = with lib; {
+    description = "A lightning fast version of tmux-fingers written in Rust, copy/pasting tmux like vimium/vimperator";
+    homepage = "https://github.com/fcsonline/tmux-thumbs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ papojari ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2cb33763c823..adc755588a2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10570,6 +10570,8 @@ with pkgs;
 
   tmux-cssh = callPackage ../tools/misc/tmux-cssh { };
 
+  tmux-thumbs = callPackage ../tools/inputmethods/tmux-thumbs { };
+
   tmuxp = callPackage ../tools/misc/tmuxp { };
 
   tmuxinator = callPackage ../tools/misc/tmuxinator { };

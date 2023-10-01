From: "mirrorwitch" <mirrorwitch@transmom.love>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lolcat-rs: init at 1.5.0
Date: Sun, 01 Oct 2023 21:10:08 +0000
Message-ID: <258479.patch.d01da3846022@nixpkgs.nixlore.dev>
In-Reply-To: <258479@nixpkgs.nixlore.dev>
References: <258479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258479/commits/d01da3846022a069e42bca8ca5fea802fa33624a
X-GitHub-Login: mirrorwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lolcat-rs/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/misc/lolcat-rs/default.nix

diff --git a/pkgs/tools/misc/lolcat-rs/default.nix b/pkgs/tools/misc/lolcat-rs/default.nix
new file mode 100644
index 000000000000..28934fe24a82
--- /dev/null
+++ b/pkgs/tools/misc/lolcat-rs/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchgit, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lolcat-rs";
+  version = "1.5.0";
+
+  src = fetchgit {
+    # owner = "ur0";
+    url = "https://github.com/ur0/lolcat.git";
+    rev = "9621f625e1d4e7b3294facdc7a2c1cf866af722e";
+    hash = "sha256-zy8BD2F49H5jdHxMMlqUJQkHePkrApRL088xC79oP5g=";
+  };
+
+  cargoHash = "sha256-hfcQsB4c+0/BmAV7Q0NUcGjedc35teDGRv5fDyyvp2c=";
+
+  meta = with lib; {
+    description = "A rainbow version of cat, implemented in Rust for speed";
+    homepage = "https://github.com/ur0/lolcat";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mirrorwitch ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf40cc3085e3..d18324ab6148 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9961,6 +9961,8 @@ with pkgs;
 
   lolcat = callPackage ../tools/misc/lolcat { };
 
+  lolcat-rs = callPackage ../tools/misc/lolcat-rs { };
+
   lottieconverter = callPackage ../tools/misc/lottieconverter { };
 
   loudgain = callPackage ../tools/audio/loudgain/default.nix { };

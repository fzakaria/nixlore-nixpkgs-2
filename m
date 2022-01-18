From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hut: init at unstable-2022-01-18
Date: Tue, 18 Jan 2022 22:27:30 +0000
Message-ID: <155532.patch.b98c9f7566e1@nixpkgs.nixlore.dev>
In-Reply-To: <155532@nixpkgs.nixlore.dev>
References: <155532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155532/commits/b98c9f7566e16ed6f94f4d883b6f0954387ec6c0
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/hut/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/version-management/hut/default.nix

diff --git a/pkgs/applications/version-management/hut/default.nix b/pkgs/applications/version-management/hut/default.nix
new file mode 100644
index 000000000000..28c25a0dfd90
--- /dev/null
+++ b/pkgs/applications/version-management/hut/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildGoModule
+, fetchFromSourcehut
+, installShellFiles
+, scdoc
+}:
+
+buildGoModule rec {
+  pname = "hut";
+  version = "unstable-2022-01-18";
+
+  src = fetchFromSourcehut {
+    owner = "~emersion";
+    repo = "hut";
+    rev = "c039cb53135a5e9fdd4bc66e2626e3ae6e857a34";
+    sha256 = "0gfl6zdvdiip9bzvya98sln4b7bd3g1isrqfrwpcwap49xbczc3f";
+  };
+
+  vendorSha256 = "sha256-6CgHc2ASaci5ybxAvUGJHjtTFllr4RghPw8RIsGmHdo=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    scdoc
+  ];
+
+  postBuild = ''
+    scdoc < doc/hut.1.scd > hut.1
+    installManPage hut.1
+  '';
+
+  meta = with lib; {
+    description = "A CLI tool for sr.ht";
+    homepage = "https://sr.ht/~emersion/hut/";
+    license = licenses.agpl3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ _0x4A6F ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6cb53114a47..df8dd6465f74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9848,6 +9848,8 @@ with pkgs;
 
   sourcehut = callPackage ../applications/version-management/sourcehut { };
 
+  hut = callPackage ../applications/version-management/hut { };
+
   sshfs-fuse = callPackage ../tools/filesystems/sshfs-fuse { };
   sshfs = sshfs-fuse; # added 2017-08-14
 

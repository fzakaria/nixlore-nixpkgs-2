From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puppy: init at 0.0.7
Date: Mon, 21 Sep 2020 23:03:07 +0000
Message-ID: <98428.patch.fb92c1b4ae8d@nixpkgs.nixlore.dev>
In-Reply-To: <98428@nixpkgs.nixlore.dev>
References: <98428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98428/commits/fb92c1b4ae8d17e6e144d0aba9535525faa8f6ff
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  6 ++++++
 pkgs/tools/misc/puppy/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 3 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/misc/puppy/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fd1b47603a80..bc7d25a55577 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7025,6 +7025,12 @@
     githubId = 1973389;
     name = "Reuben D'Netto";
   };
+  rebecca = {
+    name = "Rebecca Turner";
+    email = "rbt@sent.as";
+    github = "9999years";
+    githubId = 15312184;
+  };
   redbaron = {
     email = "ivanov.maxim@gmail.com";
     github = "redbaron";
diff --git a/pkgs/tools/misc/puppy/default.nix b/pkgs/tools/misc/puppy/default.nix
new file mode 100644
index 000000000000..b318c96b3ca5
--- /dev/null
+++ b/pkgs/tools/misc/puppy/default.nix
@@ -0,0 +1,19 @@
+{ lib, rustPlatform, fetchCrate }:
+rustPlatform.buildRustPackage rec {
+  pname = "puppy";
+  version = "0.0.7";
+  src = fetchCrate {
+    inherit version;
+    crateName = pname;
+    sha256 = "0zxksg3ywnddm5i7ipcp2v103j64yrh3vd0z9isxv9caa6adlb1b";
+  };
+  cargoSha256 = "1qr6ng9hh2jz5qmqcp2l002djq9kqxxr42wsl827pj3vpgx3bp92";
+
+  meta = with lib; {
+    description = "A fortune(1)-like program that outputs puppy tweets";
+    homepage = "https://github.com/eiais/puppy.rs";
+    license = licenses.mit;
+    maintainers = [ maintainers.rebecca ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b889c44f29c..f044229135b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2344,6 +2344,8 @@ in
 
   pueue = callPackage ../applications/misc/pueue { };
 
+  puppy = callPackage ../tools/misc/puppy { };
+
   pixiecore = callPackage ../tools/networking/pixiecore {};
 
   pyCA = python3Packages.callPackage ../applications/video/pyca {};

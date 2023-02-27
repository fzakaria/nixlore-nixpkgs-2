From: "Woze Parrot" <wozeparrot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfxtop: init at 0.2.1
Date: Mon, 27 Feb 2023 05:49:20 +0000
Message-ID: <218563.patch.924cc0331c34@nixpkgs.nixlore.dev>
In-Reply-To: <218563@nixpkgs.nixlore.dev>
References: <218563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218563/commits/924cc0331c34273df859b91cce653fc4b91739e7
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/zfxtop/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/system/zfxtop/default.nix

diff --git a/pkgs/tools/system/zfxtop/default.nix b/pkgs/tools/system/zfxtop/default.nix
new file mode 100644
index 000000000000..79a88ade3dde
--- /dev/null
+++ b/pkgs/tools/system/zfxtop/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "zfxtop";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "ssleert";
+    repo = "zfxtop";
+    rev = version;
+    hash = "sha256-9o32sryffcCt/sBnaT5QzD5oLRfJHgq1yKP8d0pk2JQ=";
+  };
+
+  vendorHash = "sha256-H1X7j77Wp8ipgNTMZbFwoSA7NrILahFK8YwoP1W3h2c=";
+
+  meta = with lib; {
+    description = "fetch top for gen Z with X written by bubbletea enjoyer";
+    homepage = "https://github.com/ssleert/zfxtop";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ wozeparrot ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bc3228eb370..2a59307ce294 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39126,6 +39126,8 @@ with pkgs;
 
   zfs-replicate = python3Packages.callPackage ../tools/backup/zfs-replicate { };
 
+  zfxtop = callPackage ../tools/system/zfxtop { };
+
   zrepl = callPackage ../tools/backup/zrepl { };
 
   uhubctl = callPackage ../tools/misc/uhubctl {};

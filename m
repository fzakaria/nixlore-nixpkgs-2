From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ufiformat: init at 0.9.9
Date: Sun, 19 Jun 2022 19:12:32 +0000
Message-ID: <178271.patch.d678accdf871@nixpkgs.nixlore.dev>
In-Reply-To: <178271@nixpkgs.nixlore.dev>
References: <178271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178271/commits/d678accdf871a0ec007953af177ee46ee8674edc
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/ufiformat/default.nix | 29 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/system/ufiformat/default.nix

diff --git a/pkgs/tools/system/ufiformat/default.nix b/pkgs/tools/system/ufiformat/default.nix
new file mode 100644
index 000000000000..5b778c5230e3
--- /dev/null
+++ b/pkgs/tools/system/ufiformat/default.nix
@@ -0,0 +1,29 @@
+{ stdenv
+, e2fsprogs
+, fetchFromGitHub
+, lib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ufiformat";
+  version = "0.9.9";
+
+  buildInputs = [
+    e2fsprogs
+  ];
+
+  src = fetchFromGitHub {
+    owner = "tedigh";
+    repo = "ufiformat";
+    rev = "v${version}";
+    sha256 = "heFETZj9migz2s9kvmw0ZQ1ieNpU4V4Lwfp91ek2cS4=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/tedigh/ufiformat";
+    description = "Low-level disk formatting utility for USB floppy drives";
+    maintainers = [ maintainers.amarshall ];
+    platforms = platforms.linux;
+    license = licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f32d5264aebb..07f0fcadc679 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34943,6 +34943,8 @@ with pkgs;
 
   uacme = callPackage ../tools/admin/uacme { };
 
+  ufiformat = callPackage ../tools/system/ufiformat { };
+
   ums = callPackage ../servers/ums { };
 
   unityhub = callPackage ../development/tools/unityhub { };

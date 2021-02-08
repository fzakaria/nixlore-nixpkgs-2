From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mat2: init at 0.12.0
Date: Mon, 08 Feb 2021 17:10:55 +0000
Message-ID: <112413.patch.72c6efc13ebc@nixpkgs.nixlore.dev>
In-Reply-To: <112413@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413/commits/72c6efc13ebc28660e800d851dd1df03457bf3a1
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mat2/default.nix | 37 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/misc/mat2/default.nix

diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
new file mode 100644
index 000000000000..3a2d7fad8b8a
--- /dev/null
+++ b/pkgs/tools/misc/mat2/default.nix
@@ -0,0 +1,37 @@
+{ python3Packages, fetchurl, lib, pkgs }:
+
+python3Packages.buildPythonPackage rec {
+	pname = "mat2";
+	version = "0.12.0";
+
+	srcs = fetchurl {
+		url = "${meta.homepage}/-/archive/${version}/${pname}-${version}.tar.gz";
+		sha256 = "185shmq35y2qj8ydy9l6v53flv536b8hrmv35b6ly22bczfs99yj";
+	};
+
+	propagatedBuildInputs =
+		with python3Packages; [
+			mutagen
+			pygobject3
+		] ++ [
+			pkgs.bubblewrap
+			pkgs.cairo
+			pkgs.exiftool
+			pkgs.ffmpeg
+			pkgs.librsvg
+			pkgs.poppler_gi
+			pkgs.gdk_pixbuf
+		];
+
+	# Test runner seems to have incorrect PATH
+	doCheck = false;
+
+	meta = with lib; {
+		homepage = "https://0xacab.org/jvoisin/${pname}";
+		description = "Metadata Anonymisation Toolkit — remove metadata from various media formats";
+
+		license = licenses.lgpl3Plus;
+		platforms = platforms.unix;
+		maintainers = with maintainers; [ nicoo ];
+	};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74536a5f27c4..18a80f9bef5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29913,4 +29913,6 @@ in
   lc3tools = callPackage ../development/tools/lc3tools {};
 
   zktree = callPackage ../applications/misc/zktree {};
+
+  mat2 = callPackage ../tools/misc/mat2 {};
 }

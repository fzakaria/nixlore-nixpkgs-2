From: "justinlime1999" <justinlime1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maxfetch: init at 1.2.0
Date: Mon, 03 Jul 2023 19:25:03 +0000
Message-ID: <241334.patch.bc5099002adf@nixpkgs.nixlore.dev>
In-Reply-To: <241334@nixpkgs.nixlore.dev>
References: <241334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241334/commits/bc5099002adf2a4fd45a4f09a3a183daa5bf76ff
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/maxfetch/default.nix | 30 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/misc/maxfetch/default.nix

diff --git a/pkgs/tools/misc/maxfetch/default.nix b/pkgs/tools/misc/maxfetch/default.nix
new file mode 100644
index 000000000000..4fd564a4d3af
--- /dev/null
+++ b/pkgs/tools/misc/maxfetch/default.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation {
+  pname = "maxfetch";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jobcmax";
+    repo = "maxfetch";
+    rev = "78bc0e11af523bb2c96500c04836977aea79d849";
+    sha256 = "sha256-7R+6Ln3VazxMalocOqrrDNIHQJow+FigVTVvqFIrlQ8=";
+  };
+
+    installPhase = ''
+        mkdir -p $out/bin
+        chmod +x maxfetch
+        cp maxfetch $out/bin
+      '';
+
+  meta = with lib; {
+    description = "A fetching program written in shell";
+    homepage = "https://github.com/jobcmax/maxfetch";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ justinlime jobcmax ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e504c51c0d82..9921113bc341 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1711,6 +1711,8 @@ with pkgs;
 
   linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
 
+  maxfetch = callPackage ../tools/misc/maxfetch { };
+
   mbidled = callPackage ../tools/networking/mbidled { };
 
   metapixel = callPackage ../tools/graphics/metapixel { };

From: "EuAndreh" <eu@euandre.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] md4c: init at 0.4.6
Date: Tue, 03 Nov 2020 21:15:08 +0000
Message-ID: <102668.patch.ac8750731400@nixpkgs.nixlore.dev>
In-Reply-To: <102668@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668/commits/ac87507314001f7d9b5c5a4249feb061495c4d24
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/md4c/default.nix | 25 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/md4c/default.nix

diff --git a/pkgs/development/libraries/md4c/default.nix b/pkgs/development/libraries/md4c/default.nix
new file mode 100644
index 000000000000..6b85c871e0bf
--- /dev/null
+++ b/pkgs/development/libraries/md4c/default.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "md4c";
+  version = "0.4.6";
+
+  src = fetchFromGitHub {
+    owner = "mity";
+    repo = "md4c";
+    rev = "release-${version}";
+    sha256 = "0km84rmcrczq4n87ryf3ffkfbjh4jim361pbld0z8wgp60rz08dh";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with stdenv.lib; {
+    description = "C Markdown parser compliant to CommonMark";
+    homepage = "https://github.com/mity/md4c/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ euandreh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5396d4d32ba..87ab29eac793 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15505,6 +15505,8 @@ in
 
   mbedtls = callPackage ../development/libraries/mbedtls { };
 
+  md4c = callPackage ../development/libraries/md4c { };
+
   mdctags = callPackage ../development/tools/misc/mdctags { };
 
   mdds = callPackage ../development/libraries/mdds { };

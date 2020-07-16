From: "Sebastien Bariteau" <bariteau@tehama.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ugrep: init at 2.4.1
Date: Thu, 16 Jul 2020 19:27:10 +0000
Message-ID: <93296.patch.79fb39219a3d@nixpkgs.nixlore.dev>
In-Reply-To: <93296@nixpkgs.nixlore.dev>
References: <93296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93296/commits/79fb39219a3d33629165ac53ff4a4e2f8810b654
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ugrep/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/text/ugrep/default.nix

diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
new file mode 100644
index 000000000000..e0a4ef287fbe
--- /dev/null
+++ b/pkgs/tools/text/ugrep/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, stdenv, pcre2, boost, zlib, lzham }:
+
+stdenv.mkDerivation rec {
+  pname = "ugrep";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "Genivia";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "16nr7zq4l2si9pfckfinbqnv94hw51z2qcbygc9x81jbjlvg3003";
+  };
+
+  buildInputs = [ pcre2 boost zlib lzham ];
+
+  meta = with stdenv.lib; {
+    description = "Ultra fast grep with interactive query UI";
+    homepage = "https://github.com/Genivia/ugrep";
+    maintainers = with maintainers; [ numkem ];
+    license = licenses.bsd3;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78930a1796bd..319f07a79436 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7341,6 +7341,8 @@ in
   uget = callPackage ../tools/networking/uget { };
 
   uget-integrator = callPackage ../tools/networking/uget-integrator { };
+  
+  ugrep = callPackage ../tools/text/ugrep { };
 
   uif2iso = callPackage ../tools/cd-dvd/uif2iso { };
 

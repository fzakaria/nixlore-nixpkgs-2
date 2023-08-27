From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] windows.dlfcn: init at 1.3.1
Date: Sun, 27 Aug 2023 18:47:20 +0000
Message-ID: <251828.patch.097d59184b59@nixpkgs.nixlore.dev>
In-Reply-To: <251828@nixpkgs.nixlore.dev>
References: <251828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251828/commits/097d59184b593017639cb6ccce46b584b0362e5f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/default.nix       |  2 ++
 pkgs/os-specific/windows/dlfcn/default.nix | 23 ++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/os-specific/windows/dlfcn/default.nix

diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
index 12859de8a20fe..ee993cf48e8db 100644
--- a/pkgs/os-specific/windows/default.nix
+++ b/pkgs/os-specific/windows/default.nix
@@ -6,6 +6,8 @@ lib.makeScope newScope (self: with self; {
 
   cygwinSetup = callPackage ./cygwin-setup { };
 
+  dlfcn = callPackage ./dlfcn { };
+
   jom = callPackage ./jom { };
 
   w32api = callPackage ./w32api { };
diff --git a/pkgs/os-specific/windows/dlfcn/default.nix b/pkgs/os-specific/windows/dlfcn/default.nix
new file mode 100644
index 0000000000000..d1fba98e840a2
--- /dev/null
+++ b/pkgs/os-specific/windows/dlfcn/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "dlfcn";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "dlfcn-win32";
+    repo = "dlfcn-win32";
+    rev = "v${version}";
+    sha256 = "sha256-ljVTMBiGp8TPufrQcK4zQtcVH1To4zcfBAbUOb+v910=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    homepage = "https://github.com/dlfcn-win32/dlfcn-win32";
+    description = "Set of functions that allows runtime dynamic library loading";
+    license = licenses.mit;
+    platforms = platforms.windows;
+    maintainers = with maintainers; [ marius851000 ];
+  };
+}

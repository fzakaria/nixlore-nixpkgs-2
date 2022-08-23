From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Initial commit of nng.
Date: Tue, 23 Aug 2022 04:43:06 +0000
Message-ID: <187949.patch.945ae6ab9501@nixpkgs.nixlore.dev>
In-Reply-To: <187949@nixpkgs.nixlore.dev>
References: <187949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187949/commits/945ae6ab9501bf8ea0e1df186c7d753b80f63ce8
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nng/default.nix | 26 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/nng/default.nix

diff --git a/pkgs/development/libraries/nng/default.nix b/pkgs/development/libraries/nng/default.nix
new file mode 100644
index 000000000000..f68417e84ba4
--- /dev/null
+++ b/pkgs/development/libraries/nng/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, cmake, ninja }:
+
+stdenv.mkDerivation rec {
+  pname = "nng";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "nanomsg";
+    repo = "nng";
+    rev = "v${version}";
+    #rev = "169221da8d53b2ca4fda76f894bee8505887a7c6";
+    sha256 = "sha256-qbjMLpPk5FxH710Mf8AIraY0mERbaxVVhTT94W0EV+k=";
+  };
+
+  nativeBuildInputs = [ cmake ninja ];
+
+  cmakeFlags = [ "-G Ninja" ];
+
+  meta = with lib; {
+    homepage = "https://nng.nanomsg.org/";
+    description = "Nanomsg next generation";
+    license = licenses.mit;
+    mainProgram = "nngcat";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f8786a40cf4..89a1972e18ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20452,6 +20452,8 @@ with pkgs;
 
   nlohmann_json = callPackage ../development/libraries/nlohmann_json { };
 
+  nng = callPackage ../development/libraries/nng { };
+
   nntp-proxy = callPackage ../applications/networking/nntp-proxy { };
 
   non = callPackage ../applications/audio/non { stdenv = gcc10StdenvCompat; };

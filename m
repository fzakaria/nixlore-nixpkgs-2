From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glorytun: init at 0.3.4
Date: Mon, 03 Jan 2022 17:17:07 +0000
Message-ID: <153356.patch.99a048102041@nixpkgs.nixlore.dev>
In-Reply-To: <153356@nixpkgs.nixlore.dev>
References: <153356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153356/commits/99a0481020418fd2cdee68137508da7f23684930
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/glorytun/default.nix | 31 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/networking/glorytun/default.nix

diff --git a/pkgs/tools/networking/glorytun/default.nix b/pkgs/tools/networking/glorytun/default.nix
new file mode 100644
index 000000000000..84906881103d
--- /dev/null
+++ b/pkgs/tools/networking/glorytun/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, autoreconfHook
+, libsodium
+, iproute2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "glorytun";
+  version = "0.3.4";
+
+  src = fetchFromGitHub {
+    owner = "angt";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-1qHvr/tlPyWTInglZHUwpldpXOYeAL5q78t97Cav5CQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ libsodium iproute2 ];
+
+  meta = with lib; {
+    description = "Multipath UDP tunnel";
+    homepage = "https://github.com/angt/glorytun";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ georgyo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b07b3575f037..3f26caf8568b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5892,6 +5892,8 @@ with pkgs;
 
   glogg = libsForQt5.callPackage ../tools/text/glogg { };
 
+  glorytun = callPackage ../tools/networking/glorytun { };
+
   glxinfo = callPackage ../tools/graphics/glxinfo { };
 
   gmrender-resurrect = callPackage ../tools/networking/gmrender-resurrect {

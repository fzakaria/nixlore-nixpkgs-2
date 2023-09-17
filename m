From: "Red Star Over Earth" <rs0vere@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plibsys: init at 0.0.4
Date: Sun, 17 Sep 2023 08:13:18 +0000
Message-ID: <255614.patch.f141c6d3daa0@nixpkgs.nixlore.dev>
In-Reply-To: <255614@nixpkgs.nixlore.dev>
References: <255614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255614/commits/f141c6d3daa00fe0bd99f6deddeab728dca450d8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plibsys/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/pl/plibsys/package.nix

diff --git a/pkgs/by-name/pl/plibsys/package.nix b/pkgs/by-name/pl/plibsys/package.nix
new file mode 100644
index 000000000000..c502bb518436
--- /dev/null
+++ b/pkgs/by-name/pl/plibsys/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plibsys";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "saprykin";
+    repo = "plibsys";
+    rev = finalAttrs.version;
+    hash = "sha256-KOHqV2T8mB0s1n+lnxlf9+QxZhkzvZlRk7m3SqGpb4I=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    homepage = "https://github.com/saprykin/plibsys";
+    description = "Highly portable C system library: threads and synchronization, sockets, IPC, data structures and more";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rs0vere ];
+    platforms = platforms.all;
+  };
+})

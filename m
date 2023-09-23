From: "Red Star Over Earth" <rs0vere@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iowow: init at 1.4.16
Date: Sat, 23 Sep 2023 01:28:54 +0000
Message-ID: <256797.patch.e934f363153d@nixpkgs.nixlore.dev>
In-Reply-To: <256797@nixpkgs.nixlore.dev>
References: <256797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256797/commits/e934f363153d41fe8e0a92f8ad55d08e6cb0e704
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iowow/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/io/iowow/package.nix

diff --git a/pkgs/by-name/io/iowow/package.nix b/pkgs/by-name/io/iowow/package.nix
new file mode 100644
index 000000000000..f4749787994d
--- /dev/null
+++ b/pkgs/by-name/io/iowow/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "iowow";
+  version = "1.4.16";
+
+  src = fetchFromGitHub {
+    owner = "Softmotions";
+    repo = "iowow";
+    rev = "v${version}";
+    hash = "sha256-4TL/ZNVtRc4+xk1qj0pnUMIA2kyMsBcBqpMeEvvbGUg=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  postPatch = ''
+    substituteInPlace src/tmpl/libiowow.pc.in \
+      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
+      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \
+      --replace '$'{prefix}/@CMAKE_INSTALL_BINDIR@ @CMAKE_INSTALL_FULL_BINDIR@
+  '';
+
+  meta = with lib; {
+    description = "A C utility library and persistent key/value storage engine";
+    homepage = "https://github.com/Softmotions/iowow";
+    changelog = "https://github.com/Softmotions/iowow/blob/${src.rev}/Changelog";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rs0vere ];
+    platforms = platforms.all;
+  };
+}

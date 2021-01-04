From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] wlcs: init at 1.2.0
Date: Mon, 04 Jan 2021 02:49:21 +0000
Message-ID: <108366.patch.7c76ebcca5cb@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/7c76ebcca5cb952cdc9e9ee2da0881f47487f136
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wlcs/default.nix | 42 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/wayland/wlcs/default.nix

diff --git a/pkgs/tools/wayland/wlcs/default.nix b/pkgs/tools/wayland/wlcs/default.nix
new file mode 100644
index 000000000000..36b3c3814e5a
--- /dev/null
+++ b/pkgs/tools/wayland/wlcs/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchFromGitHub
+, cmake, pkg-config, gtest
+, boost, wayland
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wlcs";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "MirServer";
+    repo = "wlcs";
+    rev = "v${version}";
+    sha256 = "1l6m7gbdjicdv38ynxjpgxmzb5adafc5z9qdq9176b0vrg1wjn5y";
+  };
+
+  postPatch = ''
+    substituteInPlace cmake/FindGtestGmock.cmake \
+      --replace "REPLACE gtest gmock" "REPLACE libgtest.so libgmock.so"
+  '';
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [ boost wayland gtest ];
+
+  postInstall = ''
+    substituteInPlace $out/lib/pkgconfig/wlcs.pc \
+      --replace "prefix}/$out" 'prefix}'
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Wayland Conformance Test Suite";
+    longDescription = ''
+      wlcs aspires to be a protocol-conformance-verifying test suite usable by Wayland
+      compositor implementors.
+    '';
+    homepage = "https://github.com/MirServer/wlcs";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0016619e599d..c106832f6c3c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3684,6 +3684,8 @@ in
 
   wl-clipboard = callPackage ../tools/misc/wl-clipboard { };
 
+  wlcs = callPackage ../tools/wayland/wlcs { };
+
   wlsunset = callPackage ../tools/wayland/wlsunset { };
 
   wob = callPackage ../tools/misc/wob { };

From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minase: init at unstable-2023-01-15
Date: Mon, 31 Oct 2022 09:56:15 +0000
Message-ID: <198769.patch.f6b33b43373b@nixpkgs.nixlore.dev>
In-Reply-To: <198769@nixpkgs.nixlore.dev>
References: <198769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198769/commits/f6b33b43373b9d97a533d6984a5a823be571b35f
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/minase/default.nix          | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/file-managers/minase/default.nix

diff --git a/pkgs/applications/file-managers/minase/default.nix b/pkgs/applications/file-managers/minase/default.nix
new file mode 100644
index 000000000000..d591aad835a0
--- /dev/null
+++ b/pkgs/applications/file-managers/minase/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libuchardet
+, libiconv
+, taglib
+, zlib
+# Whether to use nano's syntax highlighting files
+, withNano ? true, nano
+}:
+
+stdenv.mkDerivation {
+  pname = "minase";
+  version = "unstable-2023-01-15";
+
+  src = fetchFromGitHub {
+    owner = "SAT1226";
+    repo = "Minase";
+    rev = "b9135d4d0f51fe27534f9ae0713d0fe952f5dd06"; # master
+    hash = "sha256-Ex44qVJOiLnz+kAqELCjKTTPagG0EpAPkCdv/OI05SM=";
+  };
+
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
+    substituteInPlace CMakeLists.txt --replace " -mfpmath=both" ""
+  '' + lib.optionalString withNano ''
+    substituteInPlace main.cpp --replace "/usr/share/nano" "${nano}/share/nano"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libuchardet
+    libiconv
+    taglib
+    zlib
+  ];
+
+  meta = with lib; {
+    description = "Terminal file manager";
+    homepage = "https://github.com/SAT1226/Minase";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ chuangzhu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48097badba56..99d82f2f7d3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2282,6 +2282,8 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
+  minase = callPackage ../applications/file-managers/minase { };
+
   mucommander = callPackage ../applications/file-managers/mucommander { };
 
   nimmm = callPackage ../applications/file-managers/nimmm { };

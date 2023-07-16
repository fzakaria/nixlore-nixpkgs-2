From: "marble" <git@computer-in.love>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minichlink: init at version bbe0e83
Date: Sun, 16 Jul 2023 16:59:08 +0000
Message-ID: <243828.patch.387504855251@nixpkgs.nixlore.dev>
In-Reply-To: <243828@nixpkgs.nixlore.dev>
References: <243828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243828/commits/3875048552511d0b9fe0a6e564b3f2a02a24a159
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this add the ch32v003 debugging tool by cnlohr
currently there is no explicit versioning, as it is part of a bigger repo
---
 .../embedded/minichlink/default.nix           | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/embedded/minichlink/default.nix

diff --git a/pkgs/development/embedded/minichlink/default.nix b/pkgs/development/embedded/minichlink/default.nix
new file mode 100644
index 000000000000..43ef8e10eeb3
--- /dev/null
+++ b/pkgs/development/embedded/minichlink/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, lib, fetchFromGitHub, libusb1 }:
+
+stdenv.mkDerivation rec {
+  pname = "minichlink";
+  version = "bbe0e8333eca4d3f74b774491be8bf5716c9f27b";
+
+  src = fetchFromGitHub {
+    owner = "cnlohr";
+    repo = "ch32v003fun";
+    rev = version;
+    sha256 = "sha256-hHU+TrBHGtAIt7plD4cKdYDtS6fjPpnXItD6IQdAPgM=";
+  };
+
+  buildInputs = [
+    libusb1.dev
+  ];
+
+  makeFlags = [
+    "-C minichlink"
+  ];
+
+  installPhase = ''
+    install -Dm755 -t $out/bin minichlink/minichlink
+  '' + lib.optionalString stdenv.isLinux ''
+    install -Dm644 -t $out/etc/udev/rules.d minichlink/99-minichlink.rules
+  '';
+
+  meta = with lib; {
+    description = "A free, open mechanism to use the CH-LinkE $4 programming dongle for the CH32V003";
+    homepage = "https://github.com/cnlohr/ch32v003fun/tree/master/minichlink";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marble ];
+    platforms = platforms.unix;
+  };
+}

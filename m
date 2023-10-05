From: "pongo1231" <pongo1999712@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpp: init at 10.0.29
Date: Thu, 05 Oct 2023 20:21:10 +0000
Message-ID: <259251.patch.158ca8c4c879@nixpkgs.nixlore.dev>
In-Reply-To: <259251@nixpkgs.nixlore.dev>
References: <259251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259251/commits/158ca8c4c87969fa2eab2e3b42da2605d2fdf807
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpp/package.nix | 34 +++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/dp/dpp/package.nix

diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
new file mode 100644
index 000000000000..4fd97ce8dbf4
--- /dev/null
+++ b/pkgs/by-name/dp/dpp/package.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, zlib
+, openssl
+, libsodium
+, libopus
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dpp";
+  version = "10.0.29";
+
+  src = fetchFromGitHub {
+    owner = "brainboxdotcc";
+    repo = "DPP";
+    rev = "v${version}";
+    sha256 = "sha256-BJMg3MLSfb9x/2lPHITeI3SWwW1OZVUUMVltTWUcw9I=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+
+  buildInputs = [ zlib openssl libsodium libopus ];
+
+  meta = with lib; {
+    description = "Lightweight and efficient library for Discord written in modern C++";
+    homepage = "https://dpp.dev/index.html";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ pongo1231 ];
+    platforms = platforms.unix;
+  };
+}

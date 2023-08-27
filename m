From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] frobby: init at 0.9.5
Date: Sun, 27 Aug 2023 17:10:37 +0000
Message-ID: <251814.patch.56b270cf4b66@nixpkgs.nixlore.dev>
In-Reply-To: <251814@nixpkgs.nixlore.dev>
References: <251814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251814/commits/56b270cf4b6617f9fd8e48226ceb3849b0c41b91
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frobby/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/fr/frobby/package.nix

diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
new file mode 100644
index 0000000000000..e8db8680d42f3
--- /dev/null
+++ b/pkgs/by-name/fr/frobby/package.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+, gmp
+, lib
+}: stdenv.mkDerivation (final: {
+  pname = "frobby";
+  version = "0.9.5";
+
+  src = fetchFromGitHub {
+    owner = "Macaulay2";
+    repo = "frobby";
+    rev = "v${final.version}";
+    hash = "sha256-wa1lCqQyctS3hgs84S28aRpU9UCciI0WU9oEjAzhg44=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    gmp
+  ];
+
+  meta = with lib; {
+    description = "Computations With Monomial Ideals";
+    homepage = "https://github.com/Macaulay2/frobby";
+    license = with licenses; [ gpl2Plus ];
+    maintainers = with maintainers; [ alois31 ];
+    sourceProvenance = with sourceTypes; [ fromSource ];
+  };
+})

From: "Red Star Over Earth" <rs0vere@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdlzip: init at 1.12
Date: Fri, 22 Sep 2023 14:45:31 +0000
Message-ID: <256707.patch.a07485e8ced9@nixpkgs.nixlore.dev>
In-Reply-To: <256707@nixpkgs.nixlore.dev>
References: <256707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256707/commits/a07485e8ced90ab1d8cd20e79d3e41b048f3d8d4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdlzip/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdlzip/package.nix

diff --git a/pkgs/by-name/pd/pdlzip/package.nix b/pkgs/by-name/pd/pdlzip/package.nix
new file mode 100644
index 000000000000..1c97706e3781
--- /dev/null
+++ b/pkgs/by-name/pd/pdlzip/package.nix
@@ -0,0 +1,22 @@
+{ lib
+, stdenv
+, fetchurl
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pdlzip";
+  version = "1.12";
+
+  src = fetchurl {
+    url = "mirror://savannah/lzip/pdlzip/pdlzip-${finalAttrs.version}.tar.gz";
+    hash = "sha256-RK1QS/Ji0KpAih73uydsRRt8EtSLCJ6e7XaAfbjU/BM=";
+  };
+
+  meta = with lib; {
+    homepage = "https://www.nongnu.org/lzip/pdlzip.html";
+    description = "Public-domain version of lzip compressor";
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ rs0vere ];
+    platforms = platforms.all;
+  };
+})

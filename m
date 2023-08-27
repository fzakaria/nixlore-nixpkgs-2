From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] normaliz: init at 3.10.1
Date: Sun, 27 Aug 2023 17:10:38 +0000
Message-ID: <251814.patch.d5c9e513bf9e@nixpkgs.nixlore.dev>
In-Reply-To: <251814@nixpkgs.nixlore.dev>
References: <251814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251814/commits/d5c9e513bf9e4a93d330ff8168685521851ea39f
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/normaliz/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/no/normaliz/package.nix

diff --git a/pkgs/by-name/no/normaliz/package.nix b/pkgs/by-name/no/normaliz/package.nix
new file mode 100644
index 0000000000000..80db14d2273c0
--- /dev/null
+++ b/pkgs/by-name/no/normaliz/package.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, fetchFromGitHub
+, autoreconfHook
+, flint
+, gmp
+, nauty
+, lib
+}: stdenv.mkDerivation (final: {
+  pname = "Normaliz";
+  version = "3.10.1";
+
+  src = fetchFromGitHub {
+    owner = "Normaliz";
+    repo = "Normaliz";
+    rev = "v${final.version}";
+    hash = "sha256-nnSauTlS5R6wbaoGxR6HFacFYm5r4DAhoP9IVe4ajdc=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    flint
+    gmp
+    nauty
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "An open source tool for computations in affine monoids, vector configurations, lattice polytopes, and rational cones";
+    homepage = "https://www.normaliz.uni-osnabrueck.de/";
+    license = with licenses; [ gpl3Plus ];
+    mainProgram = "normaliz";
+    maintainers = with maintainers; [ alois31 ];
+    sourceProvenance = with sourceTypes; [ fromSource ];
+  };
+})

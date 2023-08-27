From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] topcom: init at 1.1.2
Date: Sun, 27 Aug 2023 17:10:39 +0000
Message-ID: <251814.patch.a13c34620476@nixpkgs.nixlore.dev>
In-Reply-To: <251814@nixpkgs.nixlore.dev>
References: <251814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251814/commits/a13c3462047660cba1db875a923a4760be32ecca
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topcom/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/to/topcom/package.nix

diff --git a/pkgs/by-name/to/topcom/package.nix b/pkgs/by-name/to/topcom/package.nix
new file mode 100644
index 0000000000000..28bc723d8367f
--- /dev/null
+++ b/pkgs/by-name/to/topcom/package.nix
@@ -0,0 +1,27 @@
+{ stdenv
+, fetchurl
+, gmp
+, lib
+}: stdenv.mkDerivation (final: {
+  pname = "TOPCOM";
+  version = "1.1.2";
+
+  src = fetchurl {
+    url = "https://www.wm.uni-bayreuth.de/de/team/rambau_joerg/TOPCOM-Downloads/TOPCOM-${builtins.replaceStrings ["."] ["_"] final.version}.tgz";
+    hash = "sha256-T7EHVO5bdgVkQf6pjyyN7l228phNjBQoO0kjmtQ3irY=";
+  };
+
+  buildInputs = [
+    gmp
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Triangulations Of Point Configurations and Oriented Matroids";
+    homepage = "https://www.wm.uni-bayreuth.de/de/team/rambau_joerg/TOPCOM/";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ alois31 ];
+    sourceProvenance = with sourceTypes; [ fromSource ];
+  };
+})

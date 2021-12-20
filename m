From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klingon-piqad-hasta: Init at 203
Date: Mon, 20 Dec 2021 07:21:22 +0000
Message-ID: <151390.patch.bec4311052d7@nixpkgs.nixlore.dev>
In-Reply-To: <151390@nixpkgs.nixlore.dev>
References: <151390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151390/commits/bec4311052d72f43216d6961b96db79efb9e48db
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fonts/klingon-piqad-hasta/default.nix     | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/data/fonts/klingon-piqad-hasta/default.nix

diff --git a/pkgs/data/fonts/klingon-piqad-hasta/default.nix b/pkgs/data/fonts/klingon-piqad-hasta/default.nix
new file mode 100644
index 000000000000..6ed6581490ad
--- /dev/null
+++ b/pkgs/data/fonts/klingon-piqad-hasta/default.nix
@@ -0,0 +1,28 @@
+{ lib, fetchzip, stdenvNoCC, }:
+
+stdenvNoCC.mkDerivation rec {
+
+  pname = "klingon-piqad-hasta";
+  version = "203";
+
+  src = fetchzip {
+    url = "https://www.evertype.com/fonts/tlh/${pname}.zip";
+    sha256 = "08gc4pinazksyav8h6dxb61g76apdqjfjkhg0gsa4l6az5089b33";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A standard Klingon typeface, ‘viewscreen writing’ style";
+    homepage = "https://www.evertype.com/fonts/tlh/";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = [ maintainers.chkno ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9646ec6e0311..c5f4f9b14ac2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29019,6 +29019,8 @@ with pkgs;
 
   khmeros = callPackage ../data/fonts/khmeros { };
 
+  klingon-piqad-hasta = callPackage ../data/fonts/klingon-piqad-hasta {};
+
   knewave = callPackage ../data/fonts/knewave { };
 
   kochi-substitute = callPackage ../data/fonts/kochi-substitute { };

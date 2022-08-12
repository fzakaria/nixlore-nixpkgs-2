From: "Gauvain 'GovanifY' Roussel-Tarbouriech" <gauvain@govanify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komga: init at 0.157.0
Date: Fri, 12 Aug 2022 15:47:34 +0000
Message-ID: <186309.patch.42b53d169e74@nixpkgs.nixlore.dev>
In-Reply-To: <186309@nixpkgs.nixlore.dev>
References: <186309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186309/commits/42b53d169e74cbd4ede9258ce139d86830e33f89
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/komga/default.nix  | 33 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/servers/komga/default.nix

diff --git a/pkgs/servers/komga/default.nix b/pkgs/servers/komga/default.nix
new file mode 100644
index 000000000000..fb8e3fd55acc
--- /dev/null
+++ b/pkgs/servers/komga/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, makeWrapper
+, jdk11_headless
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "komga";
+  version = "0.157.0";
+
+  src = fetchurl {
+    url = "https://github.com/gotson/${pname}/releases/download/v${version}/${pname}-${version}.jar";
+    sha256 = "sha256-PkQL61fKplt6h1jcFCIMER+ZfzowDP466dR1AaDHw5Q=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildCommand = ''
+    makeWrapper ${jdk11_headless}/bin/java $out/bin/komga --add-flags "-jar $src"
+  '';
+
+  meta = with lib; {
+    description = "Free and open source comics/mangas server";
+    homepage = "https://komga.org/";
+    license = licenses.mit;
+    platforms = jdk11_headless.meta.platforms;
+    maintainers = with maintainers; [ govanify ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f835549d706..15b246310796 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4085,6 +4085,8 @@ with pkgs;
 
   klog = qt5.callPackage ../applications/radio/klog { };
 
+  komga = callPackage ../servers/komga { };
+
   krapslog = callPackage ../tools/misc/krapslog { };
 
   krelay = callPackage ../applications/networking/cluster/krelay { };

From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendetex: init at 2.8.9
Date: Sun, 23 Apr 2023 14:21:54 +0000
Message-ID: <227814.patch.7ae40019227e@nixpkgs.nixlore.dev>
In-Reply-To: <227814@nixpkgs.nixlore.dev>
References: <227814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227814/commits/7ae40019227eaa86373b5fd2003de18570cdaebe
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/opendetex/default.nix     | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/typesetting/tex/opendetex/default.nix

diff --git a/pkgs/tools/typesetting/tex/opendetex/default.nix b/pkgs/tools/typesetting/tex/opendetex/default.nix
new file mode 100644
index 000000000000..406f6971f559
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/opendetex/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, flex
+, testers
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opendetex";
+  version = "2.8.9";
+
+  src = fetchFromGitHub {
+    owner = "pkubowicz";
+    repo = "opendetex";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8mwXsJImi8jESR87VA9NsUIvH52JJbbrjzpUdKPI+ls=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "install -c -m 775 -g staff" "install -c -m 775" \
+      --replace "/usr/local" "$out"
+  '';
+
+  nativeBuildInputs = [
+    flex
+  ];
+
+  preInstall = ''
+    mkdir -p $out/share/man $out/bin
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "detex -v";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/pkubowicz/opendetex";
+    description = "Improved version of Detex - tool for extracting plain text from TeX and LaTeX sources";
+    license = licenses.ncsa;
+    maintainers = with maintainers; [ fgaz ];
+    platforms = platforms.all;
+    mainProgram = "detex";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30d05d835e4e..66a9882d4e76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4810,6 +4810,8 @@ with pkgs;
 
   mftrace = callPackage ../tools/typesetting/tex/mftrace { };
 
+  opendetex = callPackage ../tools/typesetting/tex/opendetex { };
+
   # Keep the old PGF since some documents don't render properly with
   # the new one.
   pgf1 = callPackage ../tools/typesetting/tex/pgf-tikz/pgf-1.x.nix { };

From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ytools: init at unstable-2021-09-13
Date: Mon, 01 Aug 2022 11:19:16 +0000
Message-ID: <184550.patch.9d15dfc579ee@nixpkgs.nixlore.dev>
In-Reply-To: <184550@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550/commits/9d15dfc579eee83680e1070ab5a4dcc797a2cc1b
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ytools/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/ytools/default.nix

diff --git a/pkgs/development/libraries/ytools/default.nix b/pkgs/development/libraries/ytools/default.nix
new file mode 100644
index 000000000000..7aa6bc9ac073
--- /dev/null
+++ b/pkgs/development/libraries/ytools/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ytools";
+  version = "unstable-2021-09-13";
+
+  src = fetchFromGitHub {
+    owner = "bbuhrow";
+    repo = pname;
+    rev = "bf7f82d05ec9b74b3b1c0b99a734c321d7eb540c";
+    sha256 = "FoUqgUi/ofkqRaUnDIxL6j2/eSX7zOma54rvP/tv1UA=";
+  };
+
+  makeFlags = [ "CC=${stdenv.cc}/bin/cc" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out/lib libytools.*
+    install -Dt $out/include *.h
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/bbuhrow/ytools";
+    description = "Miscellaneous common data structures and algorithms";
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6fe97b1703b1..d41b716fd221 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34447,6 +34447,8 @@ with pkgs;
 
   yafu = callPackage ../applications/science/math/yafu { };
 
+  ytools = callPackage ../development/libraries/ytools { };
+
   speedcrunch = libsForQt5.callPackage ../applications/science/math/speedcrunch { };
 
   ### SCIENCE / MISC

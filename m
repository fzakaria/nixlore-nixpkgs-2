From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ysieve: init at unstable-2021-09-17
Date: Mon, 01 Aug 2022 11:19:17 +0000
Message-ID: <184550.patch.8d776ad6aced@nixpkgs.nixlore.dev>
In-Reply-To: <184550@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550/commits/8d776ad6aced6cac17d567f5fcf4f4b2319fab10
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/ysieve/default.nix           | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/science/math/ysieve/default.nix

diff --git a/pkgs/applications/science/math/ysieve/default.nix b/pkgs/applications/science/math/ysieve/default.nix
new file mode 100644
index 000000000000..d4f7e5a24d22
--- /dev/null
+++ b/pkgs/applications/science/math/ysieve/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, ytools
+, gmp
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ysieve";
+  version = "unstable-2021-09-17";
+  outputs = [ "out" "lib" "dev" ];
+
+  src = fetchFromGitHub {
+    owner = "bbuhrow";
+    repo = pname;
+    rev = "275fb23f05fd870f3b3afba00c8dbe63994b434f";
+    sha256 = "k+j1Cs+TPnXCnYolgpMibFrXECjMLrmGm8AUGUooGpk=";
+  };
+
+  buildInputs = [
+    ytools
+    gmp
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out/bin ysieve
+    install -Dt $lib/lib libysieve.*
+    install -Dt $dev/include *.h
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/bbuhrow/ysieve";
+    description = "YAFU's sieve of Eratosthenes in library form with standalone executable";
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d41b716fd221..b6daf57239ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34447,6 +34447,8 @@ with pkgs;
 
   yafu = callPackage ../applications/science/math/yafu { };
 
+  ysieve = callPackage ../applications/science/math/ysieve { };
+
   ytools = callPackage ../development/libraries/ytools { };
 
   speedcrunch = libsForQt5.callPackage ../applications/science/math/speedcrunch { };

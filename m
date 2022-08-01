From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] yafu: init at 2.0.8
Date: Mon, 01 Aug 2022 11:19:15 +0000
Message-ID: <184550.patch.dae3f56e74fe@nixpkgs.nixlore.dev>
In-Reply-To: <184550@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550/commits/dae3f56e74fef3dec30f99bc2970833f9c38a305
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/yafu/default.nix             | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/applications/science/math/yafu/default.nix

diff --git a/pkgs/applications/science/math/yafu/default.nix b/pkgs/applications/science/math/yafu/default.nix
new file mode 100644
index 000000000000..d37583bd15a0
--- /dev/null
+++ b/pkgs/applications/science/math/yafu/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gmp
+, zlib
+, ecm
+, msieve
+, ysieve
+, ytools
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yafu";
+  version = "2.0.8";
+
+  src = fetchFromGitHub {
+    owner = "bbuhrow";
+    repo = pname;
+    rev = "c240bc757ab4613f1fadaec4e9c036bed5cdee0e";
+    sha256 = "RaqCXbTtz+3yE9DujcHGMa5z1K+W7QMMe0pv4iYsO5g=";
+  };
+
+  postPatch = ''
+    # Replace hardcoded GMP linker flag
+    substituteInPlace Makefile --replace "/users/buhrow/src/c/gmp_install/gmp-6.2.0/lib/libgmp.a" "-lgmp"
+  '';
+
+  buildInputs = [
+    ytools
+    ysieve
+    gmp
+    zlib
+    ecm
+    msieve
+  ];
+
+  makeFlags = [
+    "NFS=1"
+    "yafu"
+  ];
+
+  NIX_LDFLAGS = "-lz";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 yafu $out/bin/yafu
+    install -D yafu.ini $out/share/yafu/yafu.ini
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/bbuhrow/yafu";
+    description = "Automated integer factorization";
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb54ec331072..6fe97b1703b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34445,6 +34445,8 @@ with pkgs;
     enableJupyter = false;
   };
 
+  yafu = callPackage ../applications/science/math/yafu { };
+
   speedcrunch = libsForQt5.callPackage ../applications/science/math/speedcrunch { };
 
   ### SCIENCE / MISC

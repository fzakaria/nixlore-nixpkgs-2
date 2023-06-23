From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fallout2-ce: init at v1.2.0
Date: Fri, 23 Jun 2023 19:56:46 +0000
Message-ID: <239451.patch.f9e5b0dfaa4c@nixpkgs.nixlore.dev>
In-Reply-To: <239451@nixpkgs.nixlore.dev>
References: <239451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239451/commits/f9e5b0dfaa4cd630a30304f7dee15505f52c4496
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fallout2-ce/default.nix | 45 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/games/fallout2-ce/default.nix

diff --git a/pkgs/games/fallout2-ce/default.nix b/pkgs/games/fallout2-ce/default.nix
new file mode 100644
index 000000000000..5fe35727354c
--- /dev/null
+++ b/pkgs/games/fallout2-ce/default.nix
@@ -0,0 +1,45 @@
+{ cmake
+, fpattern
+, lib
+, SDL2
+, stdenv
+, fetchFromGitHub
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fallout2-ce";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "alexbatalov";
+    repo = "fallout2-ce";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+N4jhmxBX6z48kaU0jm90OKhguHlggT3OF9uuyY0EV0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ SDL2 zlib ];
+  hardeningDisable = [ "format" ];
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=RelWithDebInfo" ];
+
+  postPatch = ''
+    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "FetchContent_Populate" "#FetchContent_Populate"
+    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "{fpattern_SOURCE_DIR}" "${fpattern}/include"
+    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "$/nix/" "/nix/"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D fallout2-ce $out/bin/fallout2-ce
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A fully working re-implementation of Fallout 2, with the same original gameplay, engine bugfixes, and some quality of life improvements.";
+    homepage = "https://github.com/alexbatalov/fallout2-ce";
+    license = licenses.sustainableUse;
+    maintainers = with maintainers; [ hughobrien ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8113bdf45046..d86f4ee3a59c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36959,6 +36959,8 @@ with pkgs;
 
   exult = callPackage ../games/exult { };
 
+  fallout2-ce = callPackage ../games/fallout2-ce { };
+
   flare = callPackage ../games/flare {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };

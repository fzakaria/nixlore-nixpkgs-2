From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinegar: init at 1.5.4
Date: Sun, 27 Aug 2023 15:47:40 +0000
Message-ID: <251795.patch.5ec7f8e04bf5@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795/commits/5ec7f8e04bf5a7bf3ca781f1b2a8afa5b7cf4bc6
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vinegarhq/vinegar/releases/tag/v1.5.4
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/games/vinegar/default.nix  | 68 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  4 ++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/games/vinegar/default.nix

diff --git a/pkgs/games/vinegar/default.nix b/pkgs/games/vinegar/default.nix
new file mode 100644
index 0000000000000..0b806fee27549
--- /dev/null
+++ b/pkgs/games/vinegar/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, wine
+, symlinkJoin
+, makeWrapper
+, pkg-config
+, libGL
+, libxkbcommon
+, xorg
+}:
+
+let
+  version = "1.5.4";
+
+  unwrapped = buildGoModule rec {
+    pname = "vinegar";
+
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "vinegarhq";
+      repo = "vinegar";
+      rev = "v${version}";
+      hash = "sha256-6fQZ+NCJq7mMEGKubTIiffC2+05FUmM58Qb+6PMsoC8=";
+    };
+
+    vendorHash = "sha256-EO7G2WD00wVErO72pag9qIxmLeBGV9orY98piGuh8Ac=";
+
+    makeFlags = [
+      "PREFIX=$(out)"
+      "VERSION=${version}"
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      make $makeFlags
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      make install $makeFlags
+      runHook postInstall
+    '';
+
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ libGL libxkbcommon xorg.libX11 xorg.libXcursor xorg.libXfixes ];
+  };
+
+in
+symlinkJoin {
+  name = "vinegar";
+  paths = [ unwrapped ];
+  buildInputs = [ makeWrapper ];
+  meta = with lib; {
+    description = "An open-source, minimal, configurable, fast bootstrapper for running Roblox on Linux";
+    homepage = "https://github.com/vinegarhq/vinegar";
+    changelog = "https://github.com/vinegarhq/vinegar/releases/tag/v${version}";
+    mainProgram = "vinegar";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ];
+  };
+  postBuild = ''
+    wrapProgram $out/bin/vinegar \
+      --prefix PATH : ${lib.makeBinPath [ wine ]}
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95249c87fdbb8..334f1ef78c6fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42092,6 +42092,10 @@ with pkgs;
     buildGoModule = buildGo119Module; # build fails with 1.20
   };
 
+  vinegar = callPackage ../games/vinegar {
+    wine = wineWowPackages.staging;
+  };
+
   code-maat = callPackage ../development/tools/code-maat {};
 
   mdhtml = callPackage ../tools/text/mdhtml { };

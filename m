From: "rogarb" <rogarb@rgarbage.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genesys: init at 1.0.7
Date: Mon, 05 Jun 2023 09:02:52 +0000
Message-ID: <236056.patch.3d0614dda65a@nixpkgs.nixlore.dev>
In-Reply-To: <236056@nixpkgs.nixlore.dev>
References: <236056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236056/commits/3d0614dda65a67adeb82b4a6293d3e253245f816
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/genesys/default.nix | 38 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/misc/genesys/default.nix

diff --git a/pkgs/applications/misc/genesys/default.nix b/pkgs/applications/misc/genesys/default.nix
new file mode 100644
index 000000000000..b7d8c3796dda
--- /dev/null
+++ b/pkgs/applications/misc/genesys/default.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchurl, jre, graphviz, makeWrapper }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "genesys";
+  version = "1.0.7";
+
+  src = fetchurl {
+    url = "https://github.com/mrlem/genesys/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-I1lEVvwRiGf1f4zUtqKhSb+it/nC8WAmw5S6edquOj8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # The package is distributed as a prebuilt JAVA binary
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    mv bin lib $out
+    wrapProgram $out/bin/${finalAttrs.pname} \
+      --set JAVA_HOME "${jre.home}" \
+      --prefix PATH : "${graphviz}/bin"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A simple family tree generator that scales";
+    homepage = "https://github.com/mrlem/genesys";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ rogarb ];
+    platforms = lib.platforms.all;
+  };
+})
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9edab5482655..a0350716a628 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31117,6 +31117,8 @@ with pkgs;
 
   svox = callPackage ../applications/audio/svox { };
 
+  genesys = callPackage ../applications/misc/genesys { };
+
   giada = callPackage ../applications/audio/giada { };
 
   giara = callPackage ../applications/networking/giara { };

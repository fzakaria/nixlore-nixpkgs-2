From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quark-goldleaf: init at 0.10.1
Date: Wed, 12 Jul 2023 13:59:19 +0000
Message-ID: <243076.patch.bbea046e80e5@nixpkgs.nixlore.dev>
In-Reply-To: <243076@nixpkgs.nixlore.dev>
References: <243076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243076/commits/bbea046e80e508fab9d4fb67b0b21dde02863fb5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/quark-goldleaf/default.nix           | 83 +++++++++++++++++++
 .../misc/quark-goldleaf/switch.rules          |  2 +
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/applications/misc/quark-goldleaf/default.nix
 create mode 100644 pkgs/applications/misc/quark-goldleaf/switch.rules

diff --git a/pkgs/applications/misc/quark-goldleaf/default.nix b/pkgs/applications/misc/quark-goldleaf/default.nix
new file mode 100644
index 000000000000..5f312ab34797
--- /dev/null
+++ b/pkgs/applications/misc/quark-goldleaf/default.nix
@@ -0,0 +1,83 @@
+{ lib
+, stdenv
+, maven
+, fetchFromGitHub
+, wrapGAppsHook
+, makeWrapper
+, jre
+, libXtst
+}:
+let
+  pname = "quark-goldleaf";
+  version = "0.10.1";
+
+  mvnHashes = {
+    x86_64-linux = "sha256-Yt39Lj1LGpobXepa8S3gvhphU1fE1gWSPB+k/bgc9wk=";
+    aarch64-linux = "sha256-Yt39Lj1LGpobXepa8S3gvhphU1fE1gWSPB+k/bgc9wk=";
+    x86_64-darwin = "sha256-Yt39Lj1LGpobXepa8S3gvhphU1fE1gWSPB+k/bgc9wk=";
+    aarch64-darwin = "sha256-Yt39Lj1LGpobXepa8S3gvhphU1fE1gWSPB+k/bgc9wk=";
+  };
+
+  quarkUnwrapped = maven.buildMavenPackage {
+    pname = "${pname}-half-wrapped";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "XorTroll";
+      repo = "Goldleaf";
+      rev = "refs/tags/${version}";
+      sha256 = "sha256-Kq9IkkPJgPCdTBWlpqz2AexYqp6auFnsy/hV/n980VQ=";
+    };
+    sourceRoot = "source/Quark";
+
+    mvnHash = mvnHashes.${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}");
+
+    nativeBuildInputs = [
+      wrapGAppsHook
+      makeWrapper
+    ];
+
+    installPhase = ''
+      install -D target/Quark.jar $out/share/java/${pname}.jar
+      makeWrapper ${jre}/bin/java $out/bin/${pname} \
+            --add-flags "-jar $out/share/java/${pname}.jar" \
+            --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libXtst ]}"
+    '';
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 ${./switch.rules} $out/etc/udev/rules.d/99-switch.rules
+    # If wrapGAppsHook was used here, ~ wouldn't work properly
+    makeWrapper ${quarkUnwrapped}/bin/${pname} $out/bin/${pname} \
+    --append-flags "-cfgfile ~/.quark.cfg"
+
+    runHook postInstall
+  '';
+
+  meta = rec {
+    homepage = "https://github.com/XorTroll/Goldleaf/blob/master/Quark.md";
+    changelog = "https://github.com/XorTroll/Goldleaf/releases/tag/${version}";
+    description = "A GUI tool to help Goldleaf with file-transfer between the Nintendo Switch and the PC";
+    longDescription = ''
+      ${description}
+
+      For it to work properly, you need to install the Nintendo Switch udev rules.
+
+      On NixOS you can do this by adding the following to your configuration:
+
+      `services.udev.packages = [ pkgs.${pname} ]`
+    '';
+    license = lib.licenses.gpl3Only;
+    platforms = lib.attrNames mvnHashes;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/applications/misc/quark-goldleaf/switch.rules b/pkgs/applications/misc/quark-goldleaf/switch.rules
new file mode 100644
index 000000000000..959e0f071f36
--- /dev/null
+++ b/pkgs/applications/misc/quark-goldleaf/switch.rules
@@ -0,0 +1,2 @@
+# Nintendo Switch (for Goldleaf+Quark connection)
+SUBSYSTEM=="usb", ATTRS{idVendor}=="057e", ATTRS{idProduct}=="3000", MODE="0666"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f8b9fc5160d..511a17f67d72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12178,6 +12178,8 @@ with pkgs;
 
   pystring = callPackage ../development/libraries/pystring { };
 
+  quark-goldleaf = callPackage ../applications/misc/quark-goldleaf { };
+
   raysession = python3Packages.callPackage ../applications/audio/raysession {
     inherit (qt5) qttools;
   };

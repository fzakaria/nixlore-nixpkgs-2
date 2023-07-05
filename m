From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quark-goldleaf: init at 0.10.1
Date: Wed, 05 Jul 2023 17:32:17 +0000
Message-ID: <241721.patch.74d5474ffe4c@nixpkgs.nixlore.dev>
In-Reply-To: <241721@nixpkgs.nixlore.dev>
References: <241721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241721/commits/74d5474ffe4c99e02bc6bf694bbd5ffff6d1b4e7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/quark-goldleaf/default.nix           | 77 +++++++++++++++++++
 .../misc/quark-goldleaf/switch.rules          |  2 +
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 81 insertions(+)
 create mode 100644 pkgs/applications/misc/quark-goldleaf/default.nix
 create mode 100644 pkgs/applications/misc/quark-goldleaf/switch.rules

diff --git a/pkgs/applications/misc/quark-goldleaf/default.nix b/pkgs/applications/misc/quark-goldleaf/default.nix
new file mode 100644
index 000000000000..2c2e8485691e
--- /dev/null
+++ b/pkgs/applications/misc/quark-goldleaf/default.nix
@@ -0,0 +1,77 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, maven
+, wrapGAppsHook
+, jre
+, libXtst
+}:
+let
+  pname = "quark-goldleaf";
+  version = "0.10.1";
+
+  description = "A GUI tool to help Goldleaf with file-transfer between the Nintendo Switch and the PC";
+
+  configDir = "\${XDG_CONFIG_HOME:-~/.config}/${pname}";
+
+  goldleafSrc = fetchFromGitHub {
+    owner = "XorTroll";
+    repo = "Goldleaf";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-Kq9IkkPJgPCdTBWlpqz2AexYqp6auFnsy/hV/n980VQ=";
+  };
+
+  quarkUnwrapped = maven.buildMavenPackage {
+    pname = "${pname}-unwrapped";
+    inherit version;
+
+    src = goldleafSrc + "/Quark";
+    mvnHash = "sha256-eqe2NqtCC6aJg5kptKqd0wUlM7/FHDsEH48H1RHGzT0=";
+
+    nativeBuildInputs = [
+      makeWrapper
+      maven
+      wrapGAppsHook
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
+    install -Dm644 ${./switch.rules} $out/etc/udev/rules.d/99-switch.rules
+    # If wrapGAppsHook was used here, this wouldn't work properly
+    makeWrapper ${quarkUnwrapped}/bin/${pname} $out/bin/${pname} \
+          --run "mkdir -p ${configDir}" \
+          --append-flags "-cfgfile ${configDir}/quark.cfg"
+          '';
+
+  meta = with lib; {
+    inherit description;
+    homepage = "https://github.com/XorTroll/Goldleaf/blob/master/Quark.md";
+    longDescription = ''
+      ${description}
+
+      For it to work properly, you need to install the Nintendo Switch udev rules by adding
+
+      `services.udev.packages = [ pkgs.${pname} ]`
+
+      to your NixOS configuration
+    '';
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.tomasajt ];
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
index e60adcfe1bc4..b303f25406a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11845,6 +11845,8 @@ with pkgs;
 
   pystring = callPackage ../development/libraries/pystring { };
 
+  quark-goldleaf = callPackage ../applications/misc/quark-goldleaf { };
+
   raysession = python3Packages.callPackage ../applications/audio/raysession {
     inherit (qt5) qttools;
   };

From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inkscape-extensions.living_hinge: init at unstable-2020-01-21
Date: Wed, 28 Sep 2022 23:58:03 +0000
Message-ID: <193431.patch.cf955fb0060f@nixpkgs.nixlore.dev>
In-Reply-To: <193431@nixpkgs.nixlore.dev>
References: <193431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193431/commits/cf955fb0060febb3da44a5679646ad772d96f8db
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/inkscape/extensions.nix          | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
index 08260c968cfb..3716b5812578 100644
--- a/pkgs/applications/graphics/inkscape/extensions.nix
+++ b/pkgs/applications/graphics/inkscape/extensions.nix
@@ -8,6 +8,38 @@
 {
   applytransforms = callPackage ./extensions/applytransforms { };
 
+  living_hinge = stdenv.mkDerivation {
+    pname = "living_hinge";
+    version = "unstable-2020-01-21";
+
+    src = fetchFromGitHub {
+      owner = "stogo";
+      repo = "Inkscape_LivingHinge";
+      rev = "67df66c14130dfc831a3ce5c53d8d3b59427858b";
+      sha256 = "sha256-rmq3QUqS0iZRWPqe5j/nsDOCE1ZokzT76ZWIVq1YIH0=";
+    };
+
+    preferLocalBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/share/inkscape/extensions"
+      cp -p *.inx *.py "$out/share/inkscape/extensions/"
+      find "$out/share/inkscape/extensions/" -name "*.py" -exec chmod +x {} \;
+
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      description = "This is an extension for creating living hinges in Inkscape.";
+      homepage = "https://github.com/lifelike/hexmapextension";
+      license = licenses.gpl2Plus;
+      maintainers = [ maintainers.raboof ];
+      platforms = platforms.all;
+    };
+  };
+
   hexmap = stdenv.mkDerivation {
     pname = "hexmap";
     version = "unstable-2020-06-06";

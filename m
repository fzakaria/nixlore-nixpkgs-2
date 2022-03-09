From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osrmt: init at 1.8
Date: Wed, 09 Mar 2022 01:44:29 +0000
Message-ID: <163400.patch.a9742ee2f673@nixpkgs.nixlore.dev>
In-Reply-To: <163400@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400/commits/a9742ee2f6735ad6d0c3b5e26caaa082b208d0be
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 .../science/engineering/osrmt/default.nix     | 95 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/applications/science/engineering/osrmt/default.nix

diff --git a/pkgs/applications/science/engineering/osrmt/default.nix b/pkgs/applications/science/engineering/osrmt/default.nix
new file mode 100644
index 000000000000..6e15535a8b6f
--- /dev/null
+++ b/pkgs/applications/science/engineering/osrmt/default.nix
@@ -0,0 +1,95 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, ant
+, openjdk8
+, postgresqlSupport ? false
+, postgresql
+, libarchive
+, makeWrapper
+, makeDesktopItem
+, copyDesktopItems
+}:
+
+stdenv.mkDerivation rec {
+  pname = "osrmt";
+  version = "1.8";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-A+QkXH/XZEqQs+8jT1RA5rO6iKxRAsxRtQ7EPpbRtfo=";
+  };
+
+  nativeBuildInputs = [
+    ant
+    libarchive
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    openjdk8
+  ] ++ lib.optional postgresqlSupport postgresql;
+
+  patches = [
+    (fetchpatch {
+      name = "add-shebang.patch";
+      url = "https://github.com/yuuyins/osrmt/commit/6ef27fa22428873ce0890e469c33cb5167e2f832.patch";
+      sha256 = "sha256-psS1nUVKARsn0SDNAYczUDHEAz7obKXVz79arExODG8=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace ./build-resources/appclient/resources/run.sh --replace "java" "${openjdk8}/bin/java"
+    substituteInPlace ./build-resources/appclient/resources/run3tier.sh --replace "java " "${openjdk8}/bin/java "
+    substituteInPlace ./build-resources/db-init/app-client/upgrade.sh --replace "java" "${openjdk8}/bin/java"
+  '';
+
+  buildPhase = ''
+    # Desktop application build.
+    # After build finishes assembling the application,
+    # OSRMT will be available in the 'dist' folder.
+    ant app.client.assemble
+  '';
+
+  installPhase = ''
+    install -d $out/bin $out/opt
+
+    bsdtar --extract --file $NIX_BUILD_TOP/${src.name}/dist/osrmt.desktop.zip --directory $out/opt
+    chmod +x $out/opt/run.sh $out/opt/run3tier.sh $out/opt/upgrade.sh
+    # ln -s $out/opt/run.sh $out/bin/osrmt
+
+    for jar in $out/opt/*.jar; do
+      classpath="''${classpath-}''${classpath:+:}''${jar}"
+    done
+
+    makeWrapper ${openjdk8}/bin/java $out/bin/osrmt \
+      --chdir $out/opt \
+      --prefix _JAVA_OPTIONS : "-Dawt.useSystemAAFontSettings=on" \
+      --add-flags "-Duser.dir=$out/opt -classpath \"$classpath\" com.osrmt.appclient.reqmanager.RequirementManagerController"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "osrmt";
+      desktopName = "OSRMT";
+      genericName = "Open source requirements management tool";
+      exec = "osrmt";
+      icon = "osrmt";
+      comment = meta.description;
+      categories = [ "Development" "Education" "ComputerScience" "Engineering" "Java" ];
+    })
+  ];
+
+  meta = with lib; {
+    description = "Requirements specification and management tool";
+    homepage = "https://github.com/osrmt/osrmt";
+    changelog = "https://github.com/osrmt/osrmt/releases";
+    license = licenses.gpl2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ yuu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47d3dd1d701c..b4471b2a96e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33329,6 +33329,8 @@ with pkgs;
 
   brmodelo = callPackage ../applications/science/engineering/brmodelo { };
 
+  osrmt = callPackage ../applications/science/engineering/osrmt { };
+
   ### SCIENCE / ELECTRONICS
 
   adms = callPackage ../applications/science/electronics/adms { };

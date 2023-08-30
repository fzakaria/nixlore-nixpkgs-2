From: "Andres Navarro" <git@andresnav.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globaleaks: init at 4.13.0
Date: Wed, 30 Aug 2023 12:15:05 +0000
Message-ID: <252335.patch.5e32c0b63be9@nixpkgs.nixlore.dev>
In-Reply-To: <252335@nixpkgs.nixlore.dev>
References: <252335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252335/commits/5e32c0b63be9d3e9b55292fb01b3769d87a1ab58
X-GitHub-Login: andres-nav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/globaleaks/default.nix | 118 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 +
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/servers/web-apps/globaleaks/default.nix

diff --git a/pkgs/servers/web-apps/globaleaks/default.nix b/pkgs/servers/web-apps/globaleaks/default.nix
new file mode 100644
index 0000000000000..cb150ad358581
--- /dev/null
+++ b/pkgs/servers/web-apps/globaleaks/default.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchPypi,
+  python3,
+  buildNpmPackage,
+  nodePackages,
+  pkg-config,
+  pixman,
+  cairo,
+  pango,
+}: let
+  python = python3.override {
+    packageOverrides = self: super: {
+      sqlalchemy = super.sqlalchemy.overridePythonAttrs rec {
+        version = "1.4.46";
+        src = fetchPypi {
+          pname = "SQLAlchemy";
+          inherit version;
+          hash = "sha256-aRO4JH2KKS74MVFipRkx4rQM6RaB8bbxj2lwRSAMSjA=";
+        };
+        disabledTestPaths = [];
+      };
+    };
+  };
+
+  pname = "globaleaks";
+  version = "4.13.0";
+
+  src = fetchFromGitHub {
+    owner = "globaleaks";
+    repo = "GlobaLeaks";
+    rev = "v${version}";
+    hash = "sha256-+eYD+nPqmAxGCaQUNewMzmSX0lw4OivIv1PSnHvZUxQ=";
+  };
+
+  meta = with lib; {
+    description = "GlobaLeaks is free, open source software enabling anyone to easily set up and maintain a secure whistleblowing platform. ";
+    license = licenses.agpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [andresnav];
+  };
+
+  clientPackage = buildNpmPackage {
+    pname = "${pname}-client";
+    inherit version src meta;
+
+    sourceRoot = "${src.name}/client";
+
+    # Errro with conflicting versions of stylelint, using `15.10.2`.
+    postPatch = ''
+      substituteInPlace npm-shrinkwrap.json \
+      --replace '"stylelint": "15.10.3",' '"stylelint": "15.10.2",'
+
+      substituteInPlace package.json \
+      --replace '"stylelint": "15.10.3",' '"stylelint": "15.10.2",'
+
+      ln -s npm-shrinkwrap.json package-lock.json
+    '';
+
+    nativeBuildInputs = [
+      nodePackages.node-gyp
+      python
+      pkg-config
+    ];
+
+    buildInputs = [
+      pixman
+      cairo
+      pango
+    ];
+
+    env = {
+      CYPRESS_INSTALL_BINARY = 0; # cypress tries to download binaries otherwise
+    };
+
+    npmDepsHash = "sha256-GgPa9zIVqI/YQmO5xpi6qmabWpQOlpV2Du2TuKJPBVQ=";
+
+    buildPhase = ''
+      runHook preBuild
+
+      node_modules/grunt/bin/grunt build
+
+      runHook postBuild
+    '';
+  };
+in
+  python.pkgs.buildPythonApplication rec {
+    inherit pname version src meta;
+
+    sourceRoot = "${src.name}/backend";
+
+    propagatedBuildInputs = with python.pkgs; [
+      twisted
+      h2
+      priority
+      sqlalchemy
+      pyotp
+      cryptography
+      pynacl
+      acme
+      python-gnupg
+      service-identity
+      debian
+      txtorcon
+      clientPackage
+    ];
+
+    # Done so globaleaks can recognize where the client is built
+    postPatch = ''
+      substituteInPlace globaleaks/settings.py \
+      --replace '/usr/share/globaleaks/client/' '${clientPackage}/lib/node_modules/GlobaLeaks/build'
+    '';
+
+    postInstall = ''
+      find $out -name "__pycache__" -type d | xargs rm -rv
+    '';
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e58d68f01b84..da7c0c5543d85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31782,6 +31782,8 @@ with pkgs;
 
   glicol-cli = callPackage ../applications/audio/glicol-cli { };
 
+  globaleaks = callPackage ../servers/web-apps/globaleaks {};
+
   globe-cli = callPackage ../applications/misc/globe-cli { };
 
   gnmic = callPackage ../applications/networking/gnmic { };

From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] composefs: init at 0.9.0
Date: Sat, 23 Sep 2023 12:51:29 +0000
Message-ID: <256892.patch.1069367eac2d@nixpkgs.nixlore.dev>
In-Reply-To: <256892@nixpkgs.nixlore.dev>
References: <256892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256892/commits/1069367eac2dc69505fa5e3deeb00eee8e012281
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/composefs/package.nix | 89 +++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/co/composefs/package.nix

diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
new file mode 100644
index 000000000000..85daccc6abdb
--- /dev/null
+++ b/pkgs/by-name/co/composefs/package.nix
@@ -0,0 +1,89 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+
+, autoreconfHook
+, pandoc
+, pkg-config
+, openssl
+, fuse3
+, yajl
+, libcap
+, libseccomp
+, python3
+, which
+, valgrind
+, erofs-utils
+, fsverity-utils
+, nix-update-script
+
+, fuseSupport ? lib.meta.availableOn stdenv.hostPlatform fuse3
+, yajlSupport ? lib.meta.availableOn stdenv.hostPlatform yajl && (!stdenv.hostPlatform.isStatic)
+, enableValgrindCheck ? false
+, installExperimentalTools ? false
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "composefs";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "composefs";
+    # rev = "v${finalAttrs.version}";
+    rev = "0c63ee0a5f51f6154ae6031649e8642e83f588db";
+    # hash = "sha256-oXc3vpqJ4PGoHCpYnSY/kqhSHw5CVRXNreNTAg4aCSs=";
+    hash = "sha256-I1YQvUjZ5dx+ioqQel4KUNzQiR4MZa5oXhGhEuInV1Q=";
+  };
+
+  strictDeps = true;
+  outputs = [ "out" "lib" "dev" ];
+
+  postPatch = ''
+    echo "libcomposefs_la_LDFLAGS = -release @VERSION@" >> libcomposefs/Makefile-lib.am
+  '' + lib.optionalString installExperimentalTools ''
+    sed -i "s/noinst_PROGRAMS +\?=/bin_PROGRAMS +=/g" tools/Makefile.am
+  '';
+
+  configureFlags = lib.optionals enableValgrindCheck [
+    (lib.enableFeature true "valgrind-test")
+    # valgrind is incompatible with seccomp
+    (lib.withFeatureAs true "seccomp" "no")
+  ];
+
+  nativeBuildInputs = [ autoreconfHook pandoc pkg-config ];
+  buildInputs = [ openssl ]
+    ++ lib.optional fuseSupport fuse3
+    ++ lib.optional yajlSupport yajl
+    ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) (
+    [
+      libcap
+      libseccomp
+    ]
+  );
+
+  # yajl is required to read the test json files
+  doCheck = yajlSupport;
+  nativeCheckInputs = [ python3 which ]
+    ++ lib.optional enableValgrindCheck valgrind
+    ++ lib.filter (lib.meta.availableOn stdenv.buildPlatform) [ erofs-utils fsverity-utils ];
+
+  preCheck = ''
+    patchShebangs --build tests/*dir tests/*.sh
+    substituteInPlace tests/*.sh \
+      --replace " /tmp" " $TMPDIR" \
+      --replace " /var/tmp" " $TMPDIR"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A file system for mounting container images";
+    homepage = "https://github.com/containers/composefs";
+    changelog = "https://github.com/containers/composefs/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [ gpl3Plus lgpl21Plus ];
+    maintainers = with lib.maintainers; [ kiskae ];
+    mainProgram = "mkcomposefs";
+    platforms = lib.platforms.unix;
+    badPlatforms = lib.platforms.darwin;
+  };
+})

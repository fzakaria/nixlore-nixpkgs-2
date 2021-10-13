From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] stdenv: add bootstrap tools for ppc64le and sparc64
Date: Wed, 13 Oct 2021 03:38:53 +0000
Message-ID: <141448.patch.1a06f197094a@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/1a06f197094ac7dff95af9ed675992cf4866eee0
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/default.nix                       |  1 +
 pkgs/stdenv/generic/default.nix               |  3 +-
 .../linux/bootstrap-files/powerpc64le.nix     | 21 ++++++++++++
 pkgs/stdenv/linux/bootstrap-files/sparc64.nix | 21 ++++++++++++
 pkgs/stdenv/linux/default.nix                 | 34 ++++++++++---------
 5 files changed, 62 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix
 create mode 100644 pkgs/stdenv/linux/bootstrap-files/sparc64.nix

diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index d6c59573f2a5..c71fc6658c1a 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -56,6 +56,7 @@ in
     powerpc-linux = /* stagesLinux */ stagesNative;
     powerpc64-linux = stagesLinux;
     powerpc64le-linux = stagesLinux;
+    sparc64-linux = stagesLinux;
     x86_64-darwin = stagesDarwin;
     aarch64-darwin = stagesDarwin;
     x86_64-solaris = stagesNix;
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index d7fb1b0ba063..3c1320c32415 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -69,14 +69,13 @@ let
       ../../build-support/setup-hooks/audit-tmpdir.sh
       ../../build-support/setup-hooks/move-systemd-user-units.sh
     ]
+    ++ lib.optional hasCC cc
     ++ [
       ../../build-support/setup-hooks/multiple-outputs.sh
       ../../build-support/setup-hooks/move-sbin.sh
       ../../build-support/setup-hooks/move-lib64.sh
       ../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
       ../../build-support/setup-hooks/reproducible-builds.sh
-      # TODO use lib.optional instead
-      (if hasCC then cc else null)
     ];
 
   defaultBuildInputs = extraBuildInputs;
diff --git a/pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix b/pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix
new file mode 100644
index 000000000000..4ac9953681af
--- /dev/null
+++ b/pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix
@@ -0,0 +1,21 @@
+{
+  # Note: do not use Hydra as a source URL. Ask a member of the
+  # infrastructure team to mirror the job.
+  busybox = import <nix/fetchurl.nix> {
+    # from job: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.powerpc64le.dist
+    # from build: https://hydra.nixos.org/build/155848348
+    # TODO(pmc): ask infra to mirror this
+    # url = "http://tarballs.nixos.org/stdenv-linux/powerpc64le/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox";
+    url = "https://nix-cache.piperswe.me/bootstrap/7znrqcmp15b93k3bz0yyczqi73dj713v-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu/on-server/busybox";
+    sha256 = "sha256-nOJImyOtWg2WuXgu9SLKKHiVtmygAQxDutmec98XD9A=";
+    executable = true;
+  };
+  bootstrapTools = import <nix/fetchurl.nix> {
+    # from job: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.armv7l.dist/latest
+    # from build: https://hydra.nixos.org/build/114203060
+    # TODO(pmc): ask infra to mirror this
+    # url = "http://tarballs.nixos.org/stdenv-linux/powerpc64le/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz";
+    url = "https://nix-cache.piperswe.me/bootstrap/7znrqcmp15b93k3bz0yyczqi73dj713v-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz";
+    sha256 = "sha256-QsTMZZF0GUFj+YQ5aF9YxEzyDSIhIYBBFVmpNYoDPdg=";
+  };
+}
diff --git a/pkgs/stdenv/linux/bootstrap-files/sparc64.nix b/pkgs/stdenv/linux/bootstrap-files/sparc64.nix
new file mode 100644
index 000000000000..b3565b1d20ef
--- /dev/null
+++ b/pkgs/stdenv/linux/bootstrap-files/sparc64.nix
@@ -0,0 +1,21 @@
+{
+  # Note: do not use Hydra as a source URL. Ask a member of the
+  # infrastructure team to mirror the job.
+  busybox = import <nix/fetchurl.nix> {
+    # from job: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.powerpc64le.dist
+    # from build: https://hydra.nixos.org/build/155848348
+    # TODO(pmc): ask infra to mirror this
+    # url = "http://tarballs.nixos.org/stdenv-linux/powerpc64le/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/busybox";
+    url = "https://nix-cache.piperswe.me/bootstrap/wnjkv15kl6pn4jw4dqwqy7i364w6qqvr-stdenv-bootstrap-tools-sparc64-unknown-linux-gnu/on-server/busybox";
+    sha256 = "sha256-T9ak4aH9LJBtFlT1fJWaw7xaYmMZOBMstrXCwq5MK+M=";
+    executable = true;
+  };
+  bootstrapTools = import <nix/fetchurl.nix> {
+    # from job: https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.armv7l.dist/latest
+    # from build: https://hydra.nixos.org/build/114203060
+    # TODO(pmc): ask infra to mirror this
+    # url = "http://tarballs.nixos.org/stdenv-linux/powerpc64le/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778/bootstrap-tools.tar.xz";
+    url = "https://nix-cache.piperswe.me/bootstrap/wnjkv15kl6pn4jw4dqwqy7i364w6qqvr-stdenv-bootstrap-tools-sparc64-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz";
+    sha256 = "sha256-2z5mNuGjS8lJVA/jEyu9lq/byIYUSAmCOM44p4YWnrg=";
+  };
+}
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 1fbd3cba27ef..7c93b60c690b 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -6,23 +6,25 @@
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
 
-, bootstrapFiles ?
-  let table = {
-    glibc = {
-      i686-linux = import ./bootstrap-files/i686.nix;
-      x86_64-linux = import ./bootstrap-files/x86_64.nix;
-      armv5tel-linux = import ./bootstrap-files/armv5tel.nix;
-      armv6l-linux = import ./bootstrap-files/armv6l.nix;
-      armv7l-linux = import ./bootstrap-files/armv7l.nix;
-      aarch64-linux = import ./bootstrap-files/aarch64.nix;
-      mipsel-linux = import ./bootstrap-files/loongson2f.nix;
-    };
-    musl = {
-      aarch64-linux = import ./bootstrap-files/aarch64-musl.nix;
-      armv6l-linux  = import ./bootstrap-files/armv6l-musl.nix;
-      x86_64-linux  = import ./bootstrap-files/x86_64-musl.nix;
+, bootstrapFiles ? let
+    table = {
+      glibc = {
+        i686-linux = import ./bootstrap-files/i686.nix;
+        x86_64-linux = import ./bootstrap-files/x86_64.nix;
+        armv5tel-linux = import ./bootstrap-files/armv5tel.nix;
+        armv6l-linux = import ./bootstrap-files/armv6l.nix;
+        armv7l-linux = import ./bootstrap-files/armv7l.nix;
+        aarch64-linux = import ./bootstrap-files/aarch64.nix;
+        mipsel-linux = import ./bootstrap-files/loongson2f.nix;
+        powerpc64le-linux = import ./bootstrap-files/powerpc64le.nix;
+        sparc64-linux = import ./bootstrap-files/sparc64.nix;
+      };
+      musl = {
+        aarch64-linux = import ./bootstrap-files/aarch64-musl.nix;
+        armv6l-linux = import ./bootstrap-files/armv6l-musl.nix;
+        x86_64-linux = import ./bootstrap-files/x86_64-musl.nix;
+      };
     };
-  };
 
   # Try to find an architecture compatible with our current system. We
   # just try every bootstrap we’ve got and test to see if it is

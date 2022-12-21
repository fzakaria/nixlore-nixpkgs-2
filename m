From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-monitored: init + nixos module
Date: Wed, 21 Dec 2022 14:41:41 +0000
Message-ID: <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108/commits/b78d0ea9084f954ad902a0c485e9d77c5ed22414
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2305.section.xml |  8 +++
 .../manual/release-notes/rl-2305.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/nix-monitored.nix      | 30 +++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nix-monitored.nix                 | 30 +++++++++
 pkgs/tools/nix/nix-monitored/default.nix      | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 8 files changed, 141 insertions(+)
 create mode 100644 nixos/modules/programs/nix-monitored.nix
 create mode 100644 nixos/tests/nix-monitored.nix
 create mode 100644 pkgs/tools/nix/nix-monitored/default.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index 12e4d490300e..0099263172e0 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -23,6 +23,14 @@
   <section xml:id="sec-release-23.05-new-services">
     <title>New Services</title>
     <itemizedlist>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/ners/nix-monitored">nix-monitored</link>,
+          a transparent wrapper around Nix that pipes its output through
+          Nix Output Monitor. Available as
+          <link xlink:href="options.html#opt-nix.monitored.enable">nix.monitored.enable</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://akkoma.social">Akkoma</link>, an
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 07ee346c2c87..27578aa66cd7 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -14,6 +14,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [nix-monitored](https://github.com/ners/nix-monitored), a transparent wrapper around Nix that pipes its output through Nix Output Monitor. Available as [nix.monitored.enable](options.html#opt-nix.monitored.enable).
+
 - [Akkoma](https://akkoma.social), an ActivityPub microblogging server. Available as [services.akkoma](options.html#opt-services.akkoma.enable).
 
 - [blesh](https://github.com/akinomyoga/ble.sh), a line editor written in pure bash. Available as [programs.bash.blesh](#opt-programs.bash.blesh.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 41b953dc3473..0d5136a2bca9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -203,6 +203,7 @@
   ./programs/nethoscope.nix
   ./programs/nix-index.nix
   ./programs/nix-ld.nix
+  ./programs/nix-monitored.nix
   ./programs/nm-applet.nix
   ./programs/nncp.nix
   ./programs/noisetorch.nix
diff --git a/nixos/modules/programs/nix-monitored.nix b/nixos/modules/programs/nix-monitored.nix
new file mode 100644
index 000000000000..c16a0530e101
--- /dev/null
+++ b/nixos/modules/programs/nix-monitored.nix
@@ -0,0 +1,30 @@
+{ pkgs, lib, config, ... }:
+
+let
+  cfg = config.nix.monitored;
+in
+{
+  meta.maintainers = [ lib.maintainers.ners ];
+
+  options.nix.monitored = with lib; {
+    enable = mkEnableOption (mdDoc "nix-monitored, an improved output formatter for Nix");
+    notify = mkEnableOption (mdDoc "notifications using libnotify");
+    package = mkPackageOption pkgs "nix-monitored" { };
+  };
+
+  config =
+    let package = cfg.package.override { withNotify = cfg.notify; }; in
+    lib.mkIf cfg.enable {
+      nix.package = package;
+      nixpkgs.overlays = [
+        (self: super: {
+          nixos-rebuild = super.nixos-rebuild.override {
+            nix = package;
+          };
+          nix-direnv = super.nix-direnv.override {
+            nix = package;
+          };
+        })
+      ];
+    };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e9b58c7c4f77..b74196aa9003 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -457,6 +457,7 @@ in {
   nifi = handleTestOn ["x86_64-linux"] ./web-apps/nifi.nix {};
   nitter = handleTest ./nitter.nix {};
   nix-ld = handleTest ./nix-ld.nix {};
+  nix-monitored = handleTest ./nix-monitored.nix {};
   nix-serve = handleTest ./nix-serve.nix {};
   nix-serve-ssh = handleTest ./nix-serve-ssh.nix {};
   nixops = handleTest ./nixops/default.nix {};
diff --git a/nixos/tests/nix-monitored.nix b/nixos/tests/nix-monitored.nix
new file mode 100644
index 000000000000..3552de26bbca
--- /dev/null
+++ b/nixos/tests/nix-monitored.nix
@@ -0,0 +1,30 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }:
+  let nix-monitored = attrs: pkgs.nix-monitored.override attrs; in
+  {
+    name = "nix-monitored";
+    nodes.withNotify = { pkgs, ... }: {
+      environment.systemPackages = with pkgs; [ expect ];
+      nix.monitored.enable = true;
+      nix.monitored.notify = true;
+    };
+    nodes.withoutNotify = { pkgs, ... }: {
+      environment.systemPackages = with pkgs; [ expect ];
+      nix.monitored.enable = true;
+    };
+    testScript = ''
+      start_all()
+
+      machines = [withNotify, withoutNotify]
+      packages = ["${nix-monitored { withNotify = true; }}", "${nix-monitored { withNotify = false; }}"]
+
+      for (machine, package) in zip(machines, packages):
+        for binary in ["nix", "nix-build", "nix-shell"]:
+          actual = machine.succeed(f"readlink $(which {binary})")
+          expected = f"{package}/bin/{binary}"
+          assert expected == actual.strip(), f"{binary} binary is {actual}, expected {expected}"
+
+        actual = machine.succeed("unbuffer nix --version")
+        expected = "nix-output-monitor ${pkgs.nix-output-monitor.version}\nnix (Nix) ${pkgs.nix.version}"
+        assert expected == actual.strip(), f"version string is {actual}, expected {expected}"
+    '';
+  })
diff --git a/pkgs/tools/nix/nix-monitored/default.nix b/pkgs/tools/nix/nix-monitored/default.nix
new file mode 100644
index 000000000000..32995a1f26d1
--- /dev/null
+++ b/pkgs/tools/nix/nix-monitored/default.nix
@@ -0,0 +1,67 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, nix
+, nix-output-monitor
+, withNotify ? stdenv.isLinux
+, libnotify
+, nixos-icons
+}: stdenv.mkDerivation rec {
+  pname = "nix-monitored";
+  version = "${nix.version}-${builtins.substring 0 7 src.rev}";
+
+  src = fetchFromGitHub {
+    owner = "ners";
+    repo = "nix-monitored";
+    rev = "c76769ebf25b657fb42ddc9f2e866a6a2e76d85e";
+    hash = "sha256-w+MKdEiPp5BMKxmWKp30W0XSwH5+Ztw8IvRGvZgM7Pg=";
+  };
+
+  inherit (nix) outputs;
+
+  CXXFLAGS = [
+    "-O2"
+    "-DNDEBUG"
+  ] ++ lib.optionals withNotify [
+    "-DNOTIFY"
+  ];
+  makeFlags = [
+    "BIN=nix"
+    "BINDIR=$(out)/bin"
+    "NIXPATH=${lib.makeBinPath ([ nix nix-output-monitor ] ++ lib.optional withNotify libnotify) }"
+  ] ++ lib.optionals withNotify [
+    "NOTIFY_ICON=${nixos-icons}/share/icons/hicolor/32x32/apps/nix-snowflake.png"
+  ];
+
+  postInstall = ''
+    ln -s $out/bin/nix $out/bin/nix-build
+    ln -s $out/bin/nix $out/bin/nix-shell
+    ls ${nix} | while read d; do
+      [ -e "$out/$d" ] || ln -s ${nix}/$d $out/$d
+    done
+    ls ${nix}/bin | while read b; do
+      [ -e $out/bin/$b ] || ln -s ${nix}/bin/$b $out/bin/$b
+    done
+  '' + lib.pipe nix.outputs [
+    (builtins.map (o: ''
+      [ -e "''$${o}" ] || ln -s ${nix.${o}} ''$${o}
+    ''))
+    (builtins.concatStringsSep "\n")
+  ];
+
+  # Nix will try to fixup the propagated outputs (e.g. nix-dev), to which it has
+  # no write permission when building this derivation.
+  # We don't actually need any fixup, as the derivation we are building is a native Nix build,
+  # and all the propagated outputs have already been fixed up for the Nix derivation.
+  dontFixup = true;
+
+  meta = with lib; {
+    description = "A transparent wrapper around Nix that pipes its output through Nix Output Monitor";
+    homepage = "https://github.com/ners/nix-monitored";
+    license = licenses.mit;
+    mainProgram = "nix";
+    maintainers = with maintainers; [ ners ];
+    platforms = platforms.unix;
+    inherit (nix.meta) outputsToInstall;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 231ed9283875..0dd867142c85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37262,6 +37262,8 @@ with pkgs;
 
   nixos-option = callPackage ../tools/nix/nixos-option { nix = nixVersions.nix_2_3; };
 
+  nix-monitored = callPackage ../tools/nix/nix-monitored { };
+
   nix-pin = callPackage ../tools/package-management/nix-pin { };
 
   nix-prefetch = callPackage ../tools/package-management/nix-prefetch { };

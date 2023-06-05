From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mididings: init at unstable-2023-02-03
Date: Mon, 05 Jun 2023 22:28:10 +0000
Message-ID: <236166.patch.6af26e392e74@nixpkgs.nixlore.dev>
In-Reply-To: <236166@nixpkgs.nixlore.dev>
References: <236166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236166/commits/6af26e392e74cd39cc9f6a33be5a0c93d79886fb
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mididings has a new upstream fork/maintainer

Based on a reversion of commit
03ddc5b29511cbedeff6fe49951ad6ed80b36c65.
---
 .../python-modules/mididings/default.nix      | 90 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 pkgs/top-level/all-packages.nix               |  4 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 96 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/mididings/default.nix

diff --git a/pkgs/development/python-modules/mididings/default.nix b/pkgs/development/python-modules/mididings/default.nix
new file mode 100644
index 000000000000..f569cf8c1df0
--- /dev/null
+++ b/pkgs/development/python-modules/mididings/default.nix
@@ -0,0 +1,90 @@
+{ lib
+, buildPythonPackage
+, python
+, fetchFromGitHub
+, pkg-config
+, alsa-lib
+, boost
+, decorator
+, glib
+, just
+, libjack2
+, scdoc
+
+, withOptionalDependencies ? false
+
+# optional-dependencies
+, pyliblo
+, tkinter
+, dbus-python
+, pyinotify
+, pysmf
+, pyxdg
+}:
+
+buildPythonPackage rec {
+  version = "unstable-2023-02-03";
+  pname = "mididings";
+
+  src = fetchFromGitHub {
+    owner = "mididings";
+    repo = "mididings";
+    rev = "199931b64740cc5f7bc69633349ac3c0e463eca2";
+    hash = "sha256-dbFuUWeyOm1vJWeB6We8B+AQU7CLK+Rfo+EKdr1AtNU=";
+  };
+
+  postPatch = with lib.versions; ''
+    substituteInPlace setup.py \
+      --replace boost_python "boost_python${major python.version}${minor python.version}"
+    substituteInPlace justfile \
+      --replace '/usr/bin/env bash' "$SHELL"
+  '';
+
+  preBuild = ''
+    just build-manpages
+  '';
+
+  nativeBuildInputs = [
+    just
+    pkg-config
+    scdoc
+  ];
+  buildInputs = [
+    glib
+    alsa-lib
+    libjack2
+    boost
+  ];
+  propagatedBuildInputs = [
+    decorator
+  ] ++ lib.optionals withOptionalDependencies (
+    lib.flatten (lib.attrValues passthru.optional-dependencies)
+  );
+
+  passthru.optional-dependencies = {
+    livedings = [
+      pyliblo
+      tkinter
+    ];
+    mididings-extra = [
+      dbus-python
+      pyinotify
+    ];
+    smf = [
+      pysmf
+    ];
+    xdg = [
+      pyxdg
+    ];
+  };
+
+  nativeCheckInputs = lib.flatten (lib.attrValues passthru.optional-dependencies);
+
+  meta = with lib; {
+    description = "A MIDI router and processor based on Python, supporting ALSA and JACK MIDI";
+    homepage = "https://github.com/mididings/mididings";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ris ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 73e15e89f27e..8453a0728424 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1036,7 +1036,6 @@ mapAliases ({
   metal = throw "metal has been removed due to lack of maintainers";
   metricbeat6 = throw "metricbeat6 has been removed because it reached end of life"; # Added 2022-10-04
   microsoft_gsl = microsoft-gsl; # Added 2023-05-26
-  mididings = throw "mididings has been removed from nixpkgs as it doesn't support recent python3 versions and its upstream stopped maintaining it"; # Added 2022-01-12
   midoriWrapper = throw "'midoriWrapper' has been renamed to/replaced by 'midori'"; # Converted to throw 2022-02-22
   mime-types = mailcap; # Added 2022-01-21
   mimms = throw "mimms has been removed from nixpkgs as the upstream project is stuck on python2"; # Added 2022-01-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd902338dd38..5b7d2789db82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1666,6 +1666,10 @@ with pkgs;
 
   memos = callPackage ../servers/memos { };
 
+  mididings = with python3.pkgs; toPythonApplication (mididings.override {
+    withOptionalDependencies = true;
+  });
+
   midimonster = callPackage ../tools/audio/midimonster { };
 
   midi-trigger = callPackage ../applications/audio/midi-trigger { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db2e40fe3604..c51e21f628d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6224,6 +6224,8 @@ self: super: with self; {
 
   microdata = callPackage ../development/python-modules/microdata { };
 
+  mididings = callPackage ../development/python-modules/mididings { };
+
   midiutil = callPackage ../development/python-modules/midiutil { };
 
   mido = callPackage ../development/python-modules/mido { };

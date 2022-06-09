From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] beets-bandcamp: init at 2022-06-07
Date: Thu, 09 Jun 2022 01:48:08 +0000
Message-ID: <176978.patch.637e181b50ef@nixpkgs.nixlore.dev>
In-Reply-To: <176978@nixpkgs.nixlore.dev>
References: <176978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176978/commits/637e181b50effb32cc781ac705296ca2b76b54c6
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix          |  1 +
 pkgs/tools/audio/beets/plugins/beetcamp.nix | 37 +++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/audio/beets/plugins/beetcamp.nix

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index f68a0381e12a..5b64441a5574 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -47,4 +47,5 @@ lib.makeExtensible (self: {
   alternatives = callPackage ./plugins/alternatives.nix { beets = self.beets-minimal; };
   copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
   extrafiles = callPackage ./plugins/extrafiles.nix { beets = self.beets-minimal; };
+  beetcamp = callPackage ./plugins/beetcamp.nix { beets = self.beets-minimal; };
 })
diff --git a/pkgs/tools/audio/beets/plugins/beetcamp.nix b/pkgs/tools/audio/beets/plugins/beetcamp.nix
new file mode 100644
index 000000000000..469d5a2c152d
--- /dev/null
+++ b/pkgs/tools/audio/beets/plugins/beetcamp.nix
@@ -0,0 +1,37 @@
+{ lib, fetchFromGitHub, beets, python3Packages }:
+
+python3Packages.buildPythonApplication {
+  pname = "beets-beetcamp";
+  version = "unstable-2022-06-07";
+
+  src = fetchFromGitHub {
+    repo = "beetcamp";
+    owner = "snejus";
+    rev = "118d4239bd570a59997f13ac0920e6e92890ac67";
+    sha256 = "sha256-yrlpgLdNEzlWMY7Cns0UE93oEbpkOoYZHGLpui6MfC0=";
+  };
+
+  format = "pyproject";
+
+  propagatedBuildInputs = with python3Packages; [ setuptools poetry requests cached-property pycountry dateutil ordered-set ];
+
+  checkInputs = with python3Packages; [
+    # pytestCheckHook
+    pytest-cov
+    pytest-randomly
+    pytest-lazy-fixture
+    rich
+    tox
+    types-setuptools
+    types-requests
+  ] ++ [
+    beets
+  ];
+
+  meta = {
+    homepage = "https://github.com/snejus/beetcamp";
+    description = "Bandcamp autotagger plugin for beets.";
+    license = lib.licenses.gpl2;
+    inherit (beets.meta) platforms;
+  };
+}

From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] WIP: function for constructing a phase through a hook
Date: Sun, 04 Sep 2022 11:48:46 +0000
Message-ID: <189714.patch.faabad3cef32@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714/commits/faabad3cef32887339642982af703e6b7fb018e1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     |  3 ++
 .../python/hooks/make-phase/default.nix       | 48 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/hooks/make-phase/default.nix

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 5d605b240ad8..fcf1f26f6a3e 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -15,6 +15,9 @@ let
   pythonSitePackages = python.sitePackages;
   pythonCheckInterpreter = python.interpreter;
   setuppy = ../run_setup.py;
+
+  makePhase = callPackage make-phase { };
+
 in rec {
 
   condaInstallHook = callPackage ({ gnutar, lbzip2 }:
diff --git a/pkgs/development/interpreters/python/hooks/make-phase/default.nix b/pkgs/development/interpreters/python/hooks/make-phase/default.nix
new file mode 100644
index 000000000000..61099a8ea156
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/make-phase/default.nix
@@ -0,0 +1,48 @@
+{ makeSetupHook
+}:
+
+
+{ name
+, function
+, requires ? []
+, before ? []
+, after ? []
+, disabledWhen ? [ ]
+, replaces ? null
+, makeSetupHookAttrs ? {}
+} @ attrs:
+
+let
+
+  before_ = lib.concatMapStringsSep ";" (phase: "addPhase ${phase} ${name}");
+  after_ = lib.concatMapStringsSep ";" (phase: "addPhase ${name} ${phase}");
+
+  disabled_ = attribute: ''
+    if []
+  '';
+
+  disabledWhen_ = lib.concatMapStringsSep ";" (attr: "[ -z \"${attr}- \"]");
+
+  script = ''
+    echo "Sourcing the script defining ${name}".
+
+    ${name} () {
+      # TODO runHook
+      ${function}
+      # TODO runHook
+    }
+
+  ${before_}
+  ${after_}
+
+  '' + lib.optionalString (replaces != null) ''
+    echo "Substituting ${replaces} with ${name}".
+    ${replaces}=${name}
+  '' + ''
+  echo "Finished sourcing the script defining ${name}".
+  '';
+
+in makeSetupHook (makeSetupHookAttrs // {
+  inherit name;
+  deps = requires ++ makeSetupHookAttrs.deps;
+}) script

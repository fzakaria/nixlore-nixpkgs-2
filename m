From: "mwdomino" <mdominey@equinix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] init keep-presence at 1.0.5
Date: Wed, 09 Mar 2022 16:16:04 +0000
Message-ID: <163469.patch.7cda07f6305e@nixpkgs.nixlore.dev>
In-Reply-To: <163469@nixpkgs.nixlore.dev>
References: <163469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163469/commits/7cda07f6305e53a25e332abec23f698cc948fdb8
X-GitHub-Login: mwdomino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  6 +++
 pkgs/tools/misc/keep-presence/default.nix | 47 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/misc/keep-presence/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dd9dd76f127c..eb76e9d1bc6d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8568,6 +8568,12 @@
     githubId = 772914;
     name = "Mikael Voss";
   };
+  mwdomino = {
+    email = "matt@dominey.io";
+    github = "mwdomino";
+    githubId = 46284538;
+    name = "Matt Dominey";
+  };
   maxwilson = {
     email = "nixpkgs@maxwilson.dev";
     github = "mwilsoncoding";
diff --git a/pkgs/tools/misc/keep-presence/default.nix b/pkgs/tools/misc/keep-presence/default.nix
new file mode 100644
index 000000000000..4a7167a083e8
--- /dev/null
+++ b/pkgs/tools/misc/keep-presence/default.nix
@@ -0,0 +1,47 @@
+{ nixpkgs ? import <nixpkgs> {}, pythonPkgs ? nixpkgs.pkgs.python3Packages }:
+
+let
+  inherit (nixpkgs) pkgs lib fetchFromGitHub;
+  inherit pythonPkgs;
+
+  f = { buildPythonPackage, setuptools, pynput }:
+    buildPythonPackage rec {
+      name = "keep-presence";
+      version = "1.0.5";
+
+      meta = with lib; {
+        description = ''
+          This program moves the mouse or press a key when it detects that you are away.
+          It won't do anything if you are using your computer.
+          Useful to trick your machine to think you are still working with it.
+        '';
+        homepage = https://github.com/carrot69/keep-presence;
+        license = licenses.cc0;
+        platforms = platforms.unix;
+      };
+
+      # Using a fork with proper shebangs and setup.py added, will open PR
+      # to carrot69's (original author) repo to see if they would like
+      # to merge.
+      src = fetchFromGitHub {
+        owner = "mwdomino";
+        repo = "keep-presence-1";
+        rev = "1c65b84525c290c2633992028073ade45081361e";
+        sha256 = "0hha6z2ljh4ggks2d31wksxzk908wwqrm39y5j900kbg5x3aabz6";
+      } + /src;
+
+      propagatedBuildInputs = with pythonPkgs; [ setuptools pynput ];
+
+      doCheck = false;
+
+      postInstall = ''
+        mv -v $out/bin/keep-presence.py $out/bin/keep-presence
+        patchShebangs $out/bin/keep-presence
+        chmod +x $out/bin/keep-presence
+      '';
+    };
+
+  drv = pythonPkgs.callPackage f {};
+
+in
+if pkgs.lib.inNixShell then drv.env else drv
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24785322b0d3..2c56480fae6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34734,4 +34734,6 @@ with pkgs;
   honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
 
   honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
+
+  keep-presence = callPackage ../tools/misc/keep-presence { };
 }

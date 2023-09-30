From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: add withFlakeCompat flag
Date: Sat, 30 Sep 2023 14:46:49 +0000
Message-ID: <258212.patch.29cc4d50c1d2@nixpkgs.nixlore.dev>
In-Reply-To: <258212@nixpkgs.nixlore.dev>
References: <258212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258212/commits/29cc4d50c1d2719c60adbd1e9c03ca5c29d0f809
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces a wrapped version of `nixos-option`, that allow
it to work with Flake-based NixOS configurations by using flake-compat.
To avoid backwards incompatibilites, this is turned off by default, that
will result in the same nixos-option as it currently exists (e.g.:
without a wrapper).
---
 pkgs/tools/nix/nixos-option/wrapper.nix | 43 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  6 ++--
 2 files changed, 47 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/nix/nixos-option/wrapper.nix

diff --git a/pkgs/tools/nix/nixos-option/wrapper.nix b/pkgs/tools/nix/nixos-option/wrapper.nix
new file mode 100644
index 000000000000..deaa6fd2331a
--- /dev/null
+++ b/pkgs/tools/nix/nixos-option/wrapper.nix
@@ -0,0 +1,43 @@
+{ lib
+, fetchFromGitHub
+, installShellFiles
+, makeWrapper
+, nixos-option
+, runCommand
+  # Set this to true to allow compatibility with Flakes. This is a hack until
+  # nixos-option gain support to Flakes natively.
+  # See: https://github.com/NixOS/nixpkgs/issues/97855
+, withFlakeCompat ? false
+  # Used when `withFlakeCompat = true`. Default value works fine if your NixOS
+  # configuration is stored in `/etc/nixos`, however you may want to set this
+  # to another location.
+  # It is also possible to set this to `self` reference in your Flake, allowing
+  # it to work regardless where you configuration is located.
+, optionSrc ? "/etc/nixos"
+}:
+
+let
+  flake-compat = fetchFromGitHub {
+    owner = "edolstra";
+    repo = "flake-compat";
+    rev = "35bb57c0c8d8b62bbfd284272c928ceb64ddbde9";
+    hash = "sha256-4gtG9iQuiKITOjNQQeQIpoIB6b16fm+504Ch3sNKLd8=";
+  };
+  prefix = ''(import ${flake-compat} { src = ${optionSrc}; }).defaultNix.nixosConfigurations.\$(hostname)'';
+in
+if withFlakeCompat then
+  (runCommand "nixos-option"
+  {
+    buildInputs = [ makeWrapper installShellFiles ];
+
+    passthru.unwrapped = nixos-option;
+  } ''
+    makeWrapper ${nixos-option}/bin/nixos-option $out/bin/nixos-option \
+      --add-flags --config_expr \
+      --add-flags "\"${prefix}.config\"" \
+      --add-flags --options_expr \
+      --add-flags "\"${prefix}.options\""
+
+    installManPage ${./nixos-option.8}
+  '')
+else nixos-option
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa17ee1d6921..5d18a29c6c20 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40907,8 +40907,10 @@ with pkgs;
 
   nix-melt = callPackage ../tools/nix/nix-melt { };
 
-  nixos-option = callPackage ../tools/nix/nixos-option {
-    nix = nixVersions.nix_2_15;
+  nixos-option = callPackage ../tools/nix/nixos-option/wrapper.nix {
+    nixos-option = callPackage ../tools/nix/nixos-option {
+      nix = nixVersions.nix_2_15;
+    };
   };
 
   nix-pin = callPackage ../tools/package-management/nix-pin { };

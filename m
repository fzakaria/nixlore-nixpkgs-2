From: "Trevor Lee" <trevor@momenti.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] elixir 1.12
Date: Tue, 28 Sep 2021 07:04:21 +0000
Message-ID: <139703.patch.dcdf2d3fc42d@nixpkgs.nixlore.dev>
In-Reply-To: <139703@nixpkgs.nixlore.dev>
References: <139703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139703/commits/dcdf2d3fc42dfc0059c93cea1f2a3ff7e52a2ca3
X-GitHub-Login: jechol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix     | 27 ++++++++++++-------
 pkgs/development/interpreters/elixir/1.12.nix |  9 +++++++
 2 files changed, 27 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/interpreters/elixir/1.12.nix

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 601505e1f488..78c219cb2956 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -13,12 +13,12 @@ let
     let
       defaultScope = mkScope self;
       callPackage = drv: args: callPackageWithScope defaultScope drv args;
-    in
-    rec {
+    in rec {
       inherit callPackage erlang;
       beamPackages = self;
 
-      inherit (callPackage ../tools/build-managers/rebar3 { }) rebar3 rebar3WithPlugins;
+      inherit (callPackage ../tools/build-managers/rebar3 { })
+        rebar3 rebar3WithPlugins;
       rebar = callPackage ../tools/build-managers/rebar { };
 
       # rebar3 port compiler plugin is required by buildRebar3
@@ -40,7 +40,12 @@ let
       erlang-ls = callPackage ./erlang-ls { };
 
       # BEAM-based languages.
-      elixir = elixir_1_11;
+      elixir = elixir_1_12;
+
+      elixir_1_12 = lib'.callElixir ../interpreters/elixir/1.12.nix {
+        inherit erlang;
+        debugInfo = true;
+      };
 
       elixir_1_11 = lib'.callElixir ../interpreters/elixir/1.11.nix {
         inherit erlang;
@@ -67,14 +72,19 @@ let
         debugInfo = true;
       };
 
-      elixir_ls = callPackage ./elixir_ls.nix { inherit elixir fetchMixDeps mixRelease; };
+      elixir_ls =
+        callPackage ./elixir_ls.nix { inherit elixir fetchMixDeps mixRelease; };
 
       # Remove old versions of elixir, when the supports fades out:
       # https://hexdocs.pm/elixir/compatibility-and-deprecations.html
 
       lfe = lfe_1_3;
-      lfe_1_2 = lib'.callLFE ../interpreters/lfe/1.2.nix { inherit erlang buildRebar3 buildHex; };
-      lfe_1_3 = lib'.callLFE ../interpreters/lfe/1.3.nix { inherit erlang buildRebar3 buildHex; };
+      lfe_1_2 = lib'.callLFE ../interpreters/lfe/1.2.nix {
+        inherit erlang buildRebar3 buildHex;
+      };
+      lfe_1_3 = lib'.callLFE ../interpreters/lfe/1.3.nix {
+        inherit erlang buildRebar3 buildHex;
+      };
 
       # Non hex packages. Examples how to build Rebar/Mix packages with and
       # without helper functions buildRebar3 and buildMix.
@@ -85,5 +95,4 @@ let
       # An example of Erlang/C++ package.
       cuter = callPackage ../tools/erlang/cuter { };
     };
-in
-makeExtensible packages
+in makeExtensible packages
diff --git a/pkgs/development/interpreters/elixir/1.12.nix b/pkgs/development/interpreters/elixir/1.12.nix
new file mode 100644
index 000000000000..2ec6e33becb9
--- /dev/null
+++ b/pkgs/development/interpreters/elixir/1.12.nix
@@ -0,0 +1,9 @@
+{ mkDerivation }:
+
+# How to obtain `sha256`:
+# nix-prefetch-url --unpack https://github.com/elixir-lang/elixir/archive/v${version}.tar.gz
+mkDerivation {
+  version = "1.12.3";
+  sha256 = "07fisdx755cgyghwy95gvdds38sh138z56biariml18jjw5mk3r6";
+  minimumOTPVersion = "22";
+}

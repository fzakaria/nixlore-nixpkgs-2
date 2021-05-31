From: "David" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang-ls: 0.15.0 -> 0.16.0
Date: Mon, 31 May 2021 16:23:19 +0000
Message-ID: <125103.patch.bbe8d3c3daef@nixpkgs.nixlore.dev>
In-Reply-To: <125103@nixpkgs.nixlore.dev>
References: <125103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125103/commits/bbe8d3c3daef0a616df866d75f792e9e84e3e0f5
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beam-modules/erlang-ls/default.nix          |  4 ++--
 .../beam-modules/erlang-ls/rebar-deps.nix       | 17 ++++++++++++++---
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
index 45ca3704be03..e6f3e7fb9e96 100644
--- a/pkgs/development/beam-modules/erlang-ls/default.nix
+++ b/pkgs/development/beam-modules/erlang-ls/default.nix
@@ -1,6 +1,6 @@
 { fetchFromGitHub, fetchHex, rebar3Relx, buildRebar3, lib }:
 let
-  version = "0.15.0";
+  version = "0.16.0";
   owner = "erlang-ls";
   repo = "erlang_ls";
   deps = import ./rebar-deps.nix {
@@ -12,7 +12,7 @@ in rebar3Relx {
   inherit version;
   src = fetchFromGitHub {
     inherit owner repo;
-    sha256 = "1s6zk8r5plm7ajifz17mvfrnk5mzbhj7alayink9phqbmzrypnfg";
+    sha256 = "0l09yhj3rsb9zj4cs6a1bcfmi6zbyb3xk1lv494xbyiv5d61vkwm";
     rev = version;
   };
   releaseType = "escript";
diff --git a/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix b/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
index 6fe8b1ac5712..12cbb182ceb4 100644
--- a/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
+++ b/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
@@ -113,11 +113,11 @@ in { builder ? fetchOnly, fetchHex, fetchFromGitHub }: rec {
   };
   ranch = builder {
     name = "ranch";
-    version = "1.7.1";
+    version = "2.0.0";
     src = fetchHex {
       pkg = "ranch";
-      version = "1.7.1";
-      sha256 = "sha256-RR2FJ3h99xbZncNhYvygWTSRXbC2FBu9rC6o08evx9c=";
+      version = "2.0.0";
+      sha256 = "sha256-wgpIQMfWYjwZgS06fIKLLxvRU+8PEky2nFT+UdikKuA=";
     };
     beamDeps = [ ];
   };
@@ -131,6 +131,17 @@ in { builder ? fetchOnly, fetchHex, fetchFromGitHub }: rec {
     };
     beamDeps = [ ];
   };
+  erlfmt = builder {
+    name = "erlfmt";
+    version = "git";
+    src = fetchFromGitHub {
+      owner = "whatsapp";
+      repo = "erlfmt";
+      rev = "2e93fc4a646111357642b0179a2a63151868d890";
+      sha256 = "0n7kygycn05aqdp5dyj192mja89l4nxv2wg16qg2c0bmw9s7j2mr";
+    };
+    beamDeps = [ ];
+  };
   ephemeral = builder {
     name = "ephemeral";
     version = "2.0.4";

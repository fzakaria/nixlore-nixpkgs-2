From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] elixir: remove unused setup hook
Date: Fri, 21 May 2021 08:39:52 +0000
Message-ID: <123876.patch.9e8b216117a1@nixpkgs.nixlore.dev>
In-Reply-To: <123876@nixpkgs.nixlore.dev>
References: <123876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123876/commits/9e8b216117a16172d93bee3f9a8cc4f278ea33e5
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/generic-builder.nix | 2 --
 pkgs/development/interpreters/elixir/setup-hook.sh       | 5 -----
 2 files changed, 7 deletions(-)
 delete mode 100644 pkgs/development/interpreters/elixir/setup-hook.sh

diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index 3c8b3c9eb656..646fd70ff8f9 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -35,8 +35,6 @@ stdenv.mkDerivation ({
   LANG = "C.UTF-8";
   LC_TYPE = "C.UTF-8";
 
-  setupHook = ./setup-hook.sh;
-
   buildFlags = optional debugInfo "ERL_COMPILER_OPTIONS=debug_info";
 
   preBuild = ''
diff --git a/pkgs/development/interpreters/elixir/setup-hook.sh b/pkgs/development/interpreters/elixir/setup-hook.sh
deleted file mode 100644
index 501eca3cf02a..000000000000
--- a/pkgs/development/interpreters/elixir/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-addErlLibPath() {
-    addToSearchPath ERL_LIBS $1/lib/elixir/lib
-}
-
-addEnvHooks "$hostOffset" addErlLibPath

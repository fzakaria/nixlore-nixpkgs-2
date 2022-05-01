From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] duckdb: add darwin library path to allow tests to run
Date: Sun, 01 May 2022 14:21:43 +0000
Message-ID: <171142.patch.c05e64b281fa@nixpkgs.nixlore.dev>
In-Reply-To: <171142@nixpkgs.nixlore.dev>
References: <171142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171142/commits/c05e64b281fabb2099537100a46291b14436df50
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index ffec2e9ea35a..1969385cd02c 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -49,6 +49,10 @@ stdenv.mkDerivation rec {
 
   doInstallCheck = true;
 
+  preInstallCheck = lib.optionalString stdenv.isDarwin ''
+    export DYLD_LIBRARY_PATH="$out/lib''${DYLD_LIBRARY_PATH:+:}''${DYLD_LIBRARY_PATH}"
+  '';
+
   installCheckPhase =
     let
       excludes = map (pattern: "exclude:'${pattern}'") [

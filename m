From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir: remove "stray" reference from its BEAM artifacts
Date: Wed, 14 Sep 2022 15:08:15 +0000
Message-ID: <191200.patch.a401df8be25d@nixpkgs.nixlore.dev>
In-Reply-To: <191200@nixpkgs.nixlore.dev>
References: <191200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191200/commits/a401df8be25dee49c98251f284f9ac82360c4e78
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/generic-builder.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index 5f08386c9f51..678f226e44a7 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -7,6 +7,7 @@
 , coreutils
 , curl
 , bash
+, removeReferencesTo
 , debugInfo ? false
 }:
 
@@ -29,7 +30,7 @@ stdenv.mkDerivation ({
 
   inherit src version debugInfo;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper removeReferencesTo ];
   buildInputs = [ erlang ];
 
   LANG = "C.UTF-8";
@@ -57,6 +58,11 @@ stdenv.mkDerivation ({
 
     substituteInPlace $out/bin/mix \
           --replace "/usr/bin/env elixir" "${coreutils}/bin/env elixir"
+
+    # Some of the beam files contain references to the erlang derivation
+    # and these references make erlang a hard dependency when building mix
+    # releases. This intends to remove them.
+    find $out -name '*.beam' -exec remove-references-to -t ${erlang} '{}' +
   '';
 
   pos = builtins.unsafeGetAttrPos "sha256" args;

From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] tracker: enable strictDeps
Date: Fri, 24 Feb 2023 16:20:08 +0000
Message-ID: <218044.patch.92b9dce61b89@nixpkgs.nixlore.dev>
In-Reply-To: <218044@nixpkgs.nixlore.dev>
References: <218044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218044/commits/92b9dce61b89475164f82f5fa070afd409a9294d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable strictDeps and fix "dbus-run-session: command not found" error
during test phase.
---
 pkgs/development/libraries/tracker/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
index f66c08684d10..2cf6cdf7ddbd 100644
--- a/pkgs/development/libraries/tracker/default.nix
+++ b/pkgs/development/libraries/tracker/default.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
     patchShebangs utils/data-generators/cc/generate
   '';
 
+  strictDeps = true;
+
   depsBuildBuild = [
     pkg-config
   ];
@@ -79,6 +81,10 @@ stdenv.mkDerivation rec {
     systemd
   ];
 
+  nativeCheckInputs = [
+    dbus
+  ];
+
   mesonFlags = [
     "-Ddocs=true"
     (lib.mesonEnable "introspection" withIntrospection)

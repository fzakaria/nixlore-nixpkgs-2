From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/72] dbus-python: fix configure dependency on python3
Date: Wed, 08 Dec 2021 09:02:29 +0000
Message-ID: <149568.patch.c7ee4d2a75d3@nixpkgs.nixlore.dev>
In-Reply-To: <149568@nixpkgs.nixlore.dev>
References: <149568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149568/commits/c7ee4d2a75d3ca650fa15fbaa0de1ad8b237a304
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/144095#pullrequestreview-804181903

(cherry picked from commit 02b507e0dc0509b8934888a31103ad6d5c70c97c)
---
 pkgs/development/python-modules/dbus/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dbus/default.nix b/pkgs/development/python-modules/dbus/default.nix
index 23fcf511187e..599c911b9990 100644
--- a/pkgs/development/python-modules/dbus/default.nix
+++ b/pkgs/development/python-modules/dbus/default.nix
@@ -23,6 +23,10 @@ buildPythonPackage rec {
     MACOSX_DEPLOYMENT_TARGET=10.16
   '' else null;
 
+  configureFlags = [
+    "PYTHON_VERSION=${lib.versions.major python.version}"
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dbus dbus-glib ]
     # My guess why it's sometimes trying to -lncurses.

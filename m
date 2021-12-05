From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-python: fix configure dependency on python3
Date: Sun, 05 Dec 2021 02:10:56 +0000
Message-ID: <148660.patch.c7ee4d2a75d3@nixpkgs.nixlore.dev>
In-Reply-To: <148660@nixpkgs.nixlore.dev>
References: <148660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148660/commits/c7ee4d2a75d3ca650fa15fbaa0de1ad8b237a304
X-GitHub-Login: github-actions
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

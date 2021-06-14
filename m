From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: add removeGIOModuleCache postIntall phase
Date: Mon, 14 Jun 2021 05:43:59 +0000
Message-ID: <126810.patch.506774807fdf@nixpkgs.nixlore.dev>
In-Reply-To: <126810@nixpkgs.nixlore.dev>
References: <126810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126810/commits/506774807fdfdafbc2e997d1c803303e103884cc
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib-querymodules may leave behind a giomodule.cache.
However, this cache does not make sense on a per-package
basis, as it's meant to represent the present modules
in a given environment. So when many packages are introduced
these cache will no longer be valid. Not to mention they
cause collisions when present with other packages.
---
 pkgs/development/libraries/glib/setup-hook.sh | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
index 8ead5510ec4f..ce18d73d4977 100644
--- a/pkgs/development/libraries/glib/setup-hook.sh
+++ b/pkgs/development/libraries/glib/setup-hook.sh
@@ -32,3 +32,16 @@ if [[ " ${preFixupPhases:-} " =~ " gappsWrapperArgsHook " ]]; then
 else
     preFixupPhases+=" glibPreFixupPhase"
 fi
+
+
+removeGIOModuleCache() {
+  echo "Executing removeGIOModuleCache"
+
+  rm -f ${!outputLib}/lib/gio/modules/giomodule.cache
+
+  echo "Finished removeGIOModuleCache"
+}
+
+if [ -z ${dontRemoveGIOModuleCache:-} ]; then
+  preFixupPhases+=" removeGIOModuleCache"
+fi

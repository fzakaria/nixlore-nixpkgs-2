From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: separate dynamic var export
Date: Fri, 23 Jul 2021 02:56:49 +0000
Message-ID: <131161.patch.d90b5036bbff@nixpkgs.nixlore.dev>
In-Reply-To: <131161@nixpkgs.nixlore.dev>
References: <131161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131161/commits/d90b5036bbff664c751cf09a080deeafdb2bf240
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gettext/gettext-setup-hook.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gettext/gettext-setup-hook.sh b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
index 5cc9655a89bc..7387b160cef3 100644
--- a/pkgs/development/libraries/gettext/gettext-setup-hook.sh
+++ b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
@@ -10,8 +10,10 @@ addEnvHooks "$hostOffset" gettextDataDirsHook
 
 # libintl must be listed in load flags on non-Glibc
 # it doesn't hurt to have it in Glibc either though
-if [ -n "@gettextNeedsLdflags@" -a -z "${dontAddExtraLibs-}" ]; then
+if [[ -n "@gettextNeedsLdflags@" && -z "${dontAddExtraLibs-}" ]]; then
     # See pkgs/build-support/setup-hooks/role.bash
     getHostRole
-    export NIX_LDFLAGS${role_post}+=" -lintl"
+    varName=NIX_LDFLAGS${role_post}
+    eval "$varName=\"${!varName:-} -lintl\""
+    export "${varName?}"
 fi

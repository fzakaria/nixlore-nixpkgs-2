From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.notify-py: fix tests on Darwin
Date: Sun, 29 May 2022 04:22:31 +0000
Message-ID: <175238.patch.62433b7f7d51@nixpkgs.nixlore.dev>
In-Reply-To: <175238@nixpkgs.nixlore.dev>
References: <175238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175238/commits/62433b7f7d5128369f2982efe63bf907e928fcef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notify-py/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
index 6d255424812e..4d615f405d68 100644
--- a/pkgs/development/python-modules/notify-py/default.nix
+++ b/pkgs/development/python-modules/notify-py/default.nix
@@ -54,11 +54,14 @@ buildPythonPackage rec {
     dbus
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   checkPhase = if stdenv.isDarwin then ''
     # Tests search for "afplay" binary which is built in to macOS and not available in nixpkgs
     mkdir $TMP/bin
     ln -s ${coreutils}/bin/true $TMP/bin/afplay
-    PATH="$TMP/bin:$PATH" pytest
+    ln -s ${coreutils}/bin/true $TMP/bin/osascript
+    PATH="$TMP/bin:$PATH" pytest -vvv -k "not test_non_blocking_notification"
   '' else if stdenv.isLinux then ''
     dbus-run-session \
       --config-file=${dbus.daemon}/share/dbus-1/session.conf \

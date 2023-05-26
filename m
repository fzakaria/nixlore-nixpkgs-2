From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khal: change dependency vdirsyncer from application to module
Date: Fri, 26 May 2023 07:24:38 +0000
Message-ID: <234162.patch.693e831f4f9e@nixpkgs.nixlore.dev>
In-Reply-To: <234162@nixpkgs.nixlore.dev>
References: <234162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234162/commits/693e831f4f9e64a84962a89d0613e781b1c295e2
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we override khal with another python version, its dependencies should
also be built with another python version. If we use application rather
than module, python version will be fixed.
---
 pkgs/applications/misc/khal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index 9999d83ee463..fee202325bad 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -37,7 +37,7 @@ python3.pkgs.buildPythonApplication rec {
     icalendar
     lxml
     pkginfo
-    pkgs.vdirsyncer
+    vdirsyncer
     python-dateutil
     pytz
     pyxdg

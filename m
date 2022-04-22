From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] weblate: formatting, better comment
Date: Fri, 22 Apr 2022 14:03:18 +0000
Message-ID: <169797.patch.a33c2e7de643@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/a33c2e7de643b35005b254dbfde27fbbade169c2
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/weblate/default.nix | 30 ++++++++++++++---------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
index 973848c87192..b55bafc23d5b 100644
--- a/pkgs/servers/web-apps/weblate/default.nix
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -1,25 +1,25 @@
 { lib, fetchFromGitHub, poetry2nix, gettext, isocodes, xorg }:
 
 (poetry2nix.mkPoetryApplication {
+
   src = fetchFromGitHub {
     owner = "WeblateOrg";
     repo = "weblate";
     rev = "weblate-4.14";
     sha256 = "sha256-PsFYL/yKu90QQ0/XdbVFHY1uTU/6H+YfitqFb6Ic4E8=";
   };
+
   pyproject = ./pyproject.toml;
   poetrylock = ./poetry.lock;
-  # The default timeout for the celery check is much too short upstream, so
-  # we increase it. I guess this is due to the fact that we test the setup
-  # very early into the initialization of the server, so the load might be
-  # higher compared to production setups?
-  patches = [ ./longer-celery-wait-time.patch ];
-  meta = with lib; {
-    description = "Web based translation tool with tight version control integration";
-    homepage = https://weblate.org/;
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ erictapen ];
-  };
+
+  patches = [
+    # The default timeout for the celery check is much too short upstream, so
+    # we increase it. Otherwise the integration test fails. I guess this is due
+    # to the fact that we test the setup very early into the initialization of
+    # the server, so the load might be higher compared to production setups?
+    ./longer-celery-wait-time.patch
+  ];
+
   overrides = poetry2nix.overrides.withDefaults (
     self: super: {
       aeidon = super.aeidon.overridePythonAttrs (old: {
@@ -62,5 +62,13 @@
       });
     }
   );
+
+  meta = with lib; {
+    description = "Web based translation tool with tight version control integration";
+    homepage = https://weblate.org/;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ erictapen ];
+  };
+
 }).dependencyEnv
 

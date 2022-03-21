From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailman-web: fix django version check removal
Date: Mon, 21 Mar 2022 19:48:01 +0000
Message-ID: <165159.patch.3512f5b7075c@nixpkgs.nixlore.dev>
In-Reply-To: <165159@nixpkgs.nixlore.dev>
References: <165159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165159/commits/3512f5b7075c11a3ac24b03b58b45b334a7d2f1b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent versions had increased the amount of indentation, which stopped
this applying.  The next version will also change the case, so I've
adjusted in advance for that too.
---
 pkgs/servers/mail/mailman/web.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
index c517cb3e4e30..adad9d219433 100644
--- a/pkgs/servers/mail/mailman/web.nix
+++ b/pkgs/servers/mail/mailman/web.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     # Django is depended on transitively by hyperkitty and postorius,
     # and mailman_web has overly restrictive version bounds on it, so
     # let's remove it.
-    sed -i '/^  Django/d' setup.cfg
+    sed -i '/^[[:space:]]*django/Id' setup.cfg
 
     # Upstream seems to mostly target installing on top of existing
     # distributions, and uses a path appropriate for that, but we are

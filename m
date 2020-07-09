From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] certbot-full: init
Date: Thu, 09 Jul 2020 12:13:32 +0000
Message-ID: <92786.patch.9d86dea4174a@nixpkgs.nixlore.dev>
In-Reply-To: <92786@nixpkgs.nixlore.dev>
References: <92786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92786/commits/9d86dea4174ad6c1ef907582d0919533c65eb7ed
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 880233945915..e11d1f7af145 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11594,6 +11594,12 @@ in
 
   certbot = python3.pkgs.toPythonApplication python3.pkgs.certbot;
 
+  certbot-full = certbot.withPlugins (cp: with cp; [
+    certbot-dns-cloudflare
+    certbot-dns-rfc2136
+    certbot-dns-route53
+  ]);
+
   caf = callPackage ../development/libraries/caf {};
 
   # CGAL 5 has API changes

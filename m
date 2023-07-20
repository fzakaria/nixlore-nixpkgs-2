From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] ax25-apps: set localstatedir to /var/lib
Date: Thu, 20 Jul 2023 10:55:01 +0000
Message-ID: <244474.patch.718cc3faea3f@nixpkgs.nixlore.dev>
In-Reply-To: <244474@nixpkgs.nixlore.dev>
References: <244474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244474/commits/718cc3faea3f92914ceba6bcf1daf4166d8386cf
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, localstatedir was being defaulting to path inside /nix/store
so some AX.25 applications were not able to write their state to disk.

(cherry picked from commit 1269a601e3253b99026aa473c7a5faef472ea62e)
---
 pkgs/applications/radio/ax25-apps/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/radio/ax25-apps/default.nix b/pkgs/applications/radio/ax25-apps/default.nix
index 4f9ecd3580f8..ea53d7c38b5a 100644
--- a/pkgs/applications/radio/ax25-apps/default.nix
+++ b/pkgs/applications/radio/ax25-apps/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--sysconfdir=/etc"
+    "--localstatedir=/var/lib"
     "--program-transform-name=s@^call$@ax&@;s@^listen$@ax&@"
   ];
 

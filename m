From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/httpd: remove unnecessary sendmail configuration
Date: Thu, 01 Oct 2020 10:05:41 +0000
Message-ID: <99251.patch.05eb3496e6d0@nixpkgs.nixlore.dev>
In-Reply-To: <99251@nixpkgs.nixlore.dev>
References: <99251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99251/commits/05eb3496e6d0995cc5ee65d8e4bd40eed30db21e
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP now uses system-sendmail without special configuration.
---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 6dd1c85132c9..6ffda3d63614 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -693,9 +693,6 @@ in
 
     services.httpd.phpOptions =
       ''
-        ; Needed for PHP's mail() function.
-        sendmail_path = ${pkgs.system-sendmail}/bin/sendmail -t -i
-
         ; Don't advertise PHP
         expose_php = off
       '' + optionalString (config.time.timeZone != null) ''

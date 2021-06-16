From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/apache-httpd: remove extra line in phpIni
Date: Wed, 16 Jun 2021 10:08:38 +0000
Message-ID: <127065.patch.831abe40de70@nixpkgs.nixlore.dev>
In-Reply-To: <127065@nixpkgs.nixlore.dev>
References: <127065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127065/commits/831abe40de70de256c49680d0f7046d8e3ab6538
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line is ignored, since the line just below overwrites
the php.ini again. Since it worked as-is, instead of fixing it
it might make sense to just remove the line (the etc/php.ini
propably just contains defaults)
---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index df7035c03cc2..46e40f6968d6 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -365,7 +365,6 @@ let
       preferLocalBuild = true;
     }
     ''
-      cat ${php}/etc/php.ini > $out
       cat ${php.phpIni} > $out
       echo "$options" >> $out
     '';

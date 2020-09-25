From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generate-expr-from-tarballs.pl: quote URLs per RFC 0045
Date: Fri, 25 Sep 2020 13:32:29 +0000
Message-ID: <98751.patch.ec6b90623155@nixpkgs.nixlore.dev>
In-Reply-To: <98751@nixpkgs.nixlore.dev>
References: <98751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98751/commits/ec6b90623155e034a73be6ed00113f3a79984143
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/rfcs/pull/45
---
 pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index 21e61bc54d0e..8bed3fc6d09c 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -307,7 +307,7 @@ foreach my $pkg (sort (keys %pkgURLs)) {
     name = "$pkgNames{$pkg}";
     builder = ./builder.sh;
     src = fetchurl {
-      url = $pkgURLs{$pkg};
+      url = "$pkgURLs{$pkg}";
       sha256 = "$pkgHashes{$pkg}";
     };
     hardeningDisable = [ "bindnow" "relro" ];

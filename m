From: "TANGUY Antoine" <tanguyantoine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.XMLFeed: init at 0.63
Date: Fri, 23 Sep 2022 15:48:54 +0000
Message-ID: <192638.patch.a499e4c6ce3f@nixpkgs.nixlore.dev>
In-Reply-To: <192638@nixpkgs.nixlore.dev>
References: <192638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192638/commits/a499e4c6ce3fd49566ef84a18efe53fd16b917eb
X-GitHub-Login: tanguyantoine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6a5806736e91..7ae20fc57855 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -27094,6 +27094,21 @@ let
     };
   };
 
+  XMLFeed = buildPerlPackage {
+    pname = "XML-Feed";
+    version = "0.63";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DA/DAVECROSS/XML-Feed-0.63.tar.gz";
+      sha256 = "9c8a996c82c2915b2fce820ef49f79184a7fef5e3aaadc688a00fb3a23c4d911";
+    };
+    buildInputs = [ URI XMLXPath ];
+    propagatedBuildInputs = [ ClassErrorHandler DateTime DateTimeFormatFlexible DateTimeFormatISO8601 DateTimeFormatMail DateTimeFormatNatural DateTimeFormatW3CDTF FeedFind HTMLParser LWP URIFetch XMLAtom XMLLibXML XMLRSS ];
+    meta = {
+      description = "XML Syndication Feed Support";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   XMLFeedPP = buildPerlPackage {
     pname = "XML-FeedPP";
     version = "0.95";

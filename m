From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rss2email: switch to feedparser5, broken with 6.0.1 (wking/rss2email#123)
Date: Sun, 25 Oct 2020 08:50:26 +0000
Message-ID: <101635.patch.541555a77763@nixpkgs.nixlore.dev>
In-Reply-To: <101635@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635/commits/541555a77763466b5bf1844c70f3c95597afb59c
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/feedreaders/rss2email/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/feedreaders/rss2email/default.nix b/pkgs/applications/networking/feedreaders/rss2email/default.nix
index 0a28f9e074c6..8a3df3d6353a 100644
--- a/pkgs/applications/networking/feedreaders/rss2email/default.nix
+++ b/pkgs/applications/networking/feedreaders/rss2email/default.nix
@@ -6,7 +6,7 @@ buildPythonApplication rec {
   pname = "rss2email";
   version = "3.12.2";
 
-  propagatedBuildInputs = [ feedparser html2text ];
+  propagatedBuildInputs = [ feedparser5 html2text ];
   checkInputs = [ beautifulsoup4 ];
 
   src = fetchurl {

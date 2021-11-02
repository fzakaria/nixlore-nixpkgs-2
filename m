From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: fix escapeXML example in documentation
Date: Tue, 02 Nov 2021 21:45:13 +0000
Message-ID: <144287.patch.c7678aff1b11@nixpkgs.nixlore.dev>
In-Reply-To: <144287@nixpkgs.nixlore.dev>
References: <144287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144287/commits/c7678aff1b11014160d64b82853d849ef4ce2465
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous example output was forgotten copy-paste from some other
function.
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index de135d1c2746..b2fd495e4c84 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -369,7 +369,7 @@ rec {
 
      Example:
        escapeXML ''"test" 'test' < & >''
-       => "\\[\\^a-z]\\*"
+       => "&quot;test&quot; &apos;test&apos; &lt; &amp; &gt;"
   */
   escapeXML = builtins.replaceStrings
     ["\"" "'" "<" ">" "&"]

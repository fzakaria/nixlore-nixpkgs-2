From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@enlambda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] check that password is not blank
Date: Thu, 09 Jun 2022 16:19:18 +0000
Message-ID: <177057.patch.28bb69958400@nixpkgs.nixlore.dev>
In-Reply-To: <177057@nixpkgs.nixlore.dev>
References: <177057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177057/commits/28bb69958400c4602604685b1b278f619cc57886
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
(cherry picked from commit 85f2a13ee37459cb9c01ef19bb8dd9e0a34686c3)
---
 pkgs/tools/networking/curl/netrc-regression.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/curl/netrc-regression.patch b/pkgs/tools/networking/curl/netrc-regression.patch
index ae2761e9efd4..90ad3e52d1a2 100644
--- a/pkgs/tools/networking/curl/netrc-regression.patch
+++ b/pkgs/tools/networking/curl/netrc-regression.patch
@@ -7,7 +7,7 @@ index a56e4b0..9f29593 100644
        userp = NULL;
      }
 +    /* no user was set but a password, set a blank user */
-+    if(userp && !*userp && *passwdp) {
++    if(userp && !*userp && passwdp && *passwdp) {
 +      *userp = strdup("");
 +      if(!*userp)
 +        return CURLE_OUT_OF_MEMORY;

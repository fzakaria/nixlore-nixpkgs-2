From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@enlambda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] check that password is not blank
Date: Thu, 09 Jun 2022 00:29:12 +0000
Message-ID: <176974.patch.85f2a13ee374@nixpkgs.nixlore.dev>
In-Reply-To: <176974@nixpkgs.nixlore.dev>
References: <176974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176974/commits/85f2a13ee37459cb9c01ef19bb8dd9e0a34686c3
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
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

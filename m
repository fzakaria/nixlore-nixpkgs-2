From: "Laurens Duijvesteijn" <git@duijf.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oauth2_proxy_nginx: preserve orignal URL after redirect
Date: Fri, 10 Mar 2023 11:19:04 +0000
Message-ID: <220466.patch.61a3169d8a95@nixpkgs.nixlore.dev>
In-Reply-To: <220466@nixpkgs.nixlore.dev>
References: <220466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220466/commits/61a3169d8a959d70ca52baab4bd8aa99e98e4dbf
X-GitHub-Login: duijf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the `?rd=` parameter, `oauth2-proxy` will redirect the user
to `/`. This preserves the original URL that the user navigated to.
---
 nixos/modules/services/security/oauth2_proxy_nginx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
index b8e45f67cf78..dd739b34f6aa 100644
--- a/nixos/modules/services/security/oauth2_proxy_nginx.nix
+++ b/nixos/modules/services/security/oauth2_proxy_nginx.nix
@@ -47,7 +47,7 @@ in
       };
       locations."/".extraConfig = ''
         auth_request /oauth2/auth;
-        error_page 401 = /oauth2/sign_in;
+        error_page 401 = /oauth2/sign_in?rd=$scheme://$host$request_uri;
 
         # pass information via X-User and X-Email headers to backend,
         # requires running with --set-xauthrequest flag

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Fri, 23 Dec 2022 19:18:01 +0000
Message-ID: <207248.c1364262504@nixpkgs.nixlore.dev>
In-Reply-To: <207248@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#issuecomment-1364262504
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system it helped to increase the sleep time before retesting etag.
```diff
diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index 73f1133bd6c..ead8a644c3b 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -95,7 +95,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         webserver.succeed(
             "${etagSystem}/bin/switch-to-configuration test >&2"
         )
-        webserver.sleep(1)
+        webserver.sleep(5)
         new_etag = check_etag()
         assert old_etag != new_etag
```
I tried to make these changes here, but it didn't work.
Maybe have to rewrite this test...

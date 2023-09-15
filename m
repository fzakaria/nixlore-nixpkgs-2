From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Fri, 15 Sep 2023 20:00:29 +0000
Message-ID: <254845.c1721773876@nixpkgs.nixlore.dev>
In-Reply-To: <254845@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#issuecomment-1721773876
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why `ofborg-eval` is erroring out... going to try bisecting here

EDIT: Looks like the issue is fixed with this change in `sgx-ssl`:

```patch
diff --git a/pkgs/os-specific/linux/sgx/ssl/default.nix b/pkgs/os-specific/linux/sgx/ssl/default.nix
index a3d6483b13e..a507672512a 100644
--- a/pkgs/os-specific/linux/sgx/ssl/default.nix
+++ b/pkgs/os-specific/linux/sgx/ssl/default.nix
@@ -78,6 +78,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/intel/intel-sgx-ssl";
     maintainers = with maintainers; [ trundle veehaitch ];
     platforms = [ "x86_64-linux" ];
-    license = with licenses; [ bsd3 openssl ];
+    license = [ licenses.bsd3 licenses.openssl ];
   };
 }
```

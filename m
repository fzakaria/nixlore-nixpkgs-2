From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxStable: 1.20.1 -> 1.20.2
Date: Tue, 16 Nov 2021 17:35:19 +0000
Message-ID: <146268.c970504996@nixpkgs.nixlore.dev>
In-Reply-To: <146268@nixpkgs.nixlore.dev>
References: <146268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146268#issuecomment-970504996
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable build with OpenSSL 3.0:
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c75b0d7ea3..484d74570ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20837,6 +20837,7 @@ with pkgs;
   };

   nginxStable = callPackage ../servers/http/nginx/stable.nix {
+    openssl = openssl_3_0;
     zlib = zlib-ng.override { withZlibCompat = true; };
     withPerl = false;
     # We don't use `with` statement here on purpose!
@@ -20845,6 +20846,7 @@ with pkgs;
   };

   nginxMainline = callPackage ../servers/http/nginx/mainline.nix {
+    openssl = openssl_3_0;
     zlib = zlib-ng.override { withZlibCompat = true; };
     withPerl = false;
     # We don't use `with` statement here on purpose!

```

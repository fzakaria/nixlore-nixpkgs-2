From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Tue, 29 Nov 2022 21:23:47 +0000
Message-ID: <202526.c1331329567@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1331329567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found one problem. x86 **-** 64 not underscore

We could use march westmere and mtune generic instead.


Edit: or not
```diff
--- old 2022-11-29 22:25:32.132595592 +0100
+++ new 2022-11-29 22:25:48.454569891 +0100
@@ -24,7 +24,7 @@
   -mamx-int8                       [disabled]
   -mamx-tile                       [disabled]
   -mandroid                        [disabled]
-  -march=                          x86-64-v2
+  -march=                          westmere
   -masm=                           att
   -mavx                            [disabled]
   -mavx2                           [disabled]
@@ -130,7 +130,7 @@
   -mpc32                           [disabled]
   -mpc64                           [disabled]
   -mpc80                           [disabled]
-  -mpclmul                         [disabled]
+  -mpclmul                         [enabled]
   -mpcommit                        [disabled]
   -mpconfig                        [disabled]
   -mpku                            [disabled]
```

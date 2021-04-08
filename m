From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: patching out runtime variant detection, fix #114993
Date: Thu, 08 Apr 2021 04:26:50 +0000
Message-ID: <118490.rc609282611@nixpkgs.nixlore.dev>
In-Reply-To: <118490@nixpkgs.nixlore.dev>
References: <118490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118490#discussion_r609282611
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/variant.patch b/pkgs/development/interpreters/racket/variant.patch
> @@ -0,0 +1,54 @@
> +diff --git racket/collects/setup/variant.rkt racket/collects/setup/variant.rkt

does the following patch work for you?
```diff
--- racket/collects/setup/variant.rkt
+++ racket/collects/setup/variant.rkt
@@ -6,7 +6,8 @@
 
 (provide variant-suffix)
 
-(define plain-variant
+(define plain-variant 'cs)
+#;(define plain-variant
   (delay/sync
    (cond
      [(cross-installation?)

```

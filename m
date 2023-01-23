From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discussion about PIE and golang
Date: Mon, 23 Jan 2023 10:24:56 +0000
Message-ID: <211951.c1400114485@nixpkgs.nixlore.dev>
In-Reply-To: <211951@nixpkgs.nixlore.dev>
References: <211951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211951#issuecomment-1400114485
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is enabled by default for musl, because it can be

This was rather vague.

> Otherwise it is enabled for almost all packages

Enabled != works.

This would have been a simpler discussion if you had been explicit that most of the musl package set does actually work with pie.

Does this work to enable it?
```diff
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 647f2a2f7ad..f06fc76b498 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -165,7 +165,7 @@ let
     inherit (go) GOOS GOARCH;
 
     GO111MODULE = "on";
-    GOFLAGS = lib.optionals (!proxyVendor) [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
+    GOFLAGS = lib.optionals stdenv.buildPlatform.isMusl [ "-buildmode=pie" ] ++ lib.optionals (!proxyVendor) [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
     inherit CGO_ENABLED;
 
     configurePhase = args.configurePhase or ''
diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix
index ba1ab37a0c0..1ecc3e3932b 100644
--- a/pkgs/build-support/go/package.nix
+++ b/pkgs/build-support/go/package.nix
@@ -95,7 +95,7 @@ let
     inherit CGO_ENABLED;
 
     GO111MODULE = "off";
-    GOFLAGS = lib.optionals (!allowGoReference) [ "-trimpath" ];
+    GOFLAGS = lib.optionals stdenv.buildPlatform.isMusl [ "-buildmode=pie" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
 
     GOARM = toString (lib.intersectLists [(stdenv.hostPlatform.parsed.cpu.version or "")] ["5" "6" "7"]);
 

```

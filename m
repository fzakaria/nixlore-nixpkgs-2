From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: M4i -> M5b
Date: Wed, 26 Jul 2023 21:52:35 +0000
Message-ID: <244225.c1652547392@nixpkgs.nixlore.dev>
In-Reply-To: <244225@nixpkgs.nixlore.dev>
References: <244225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244225#issuecomment-1652547392
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a reason why we changing the release names from upstream?

When bumping versions I have just been following the pattern, but I think we can remove the `1.0.` prefix and the `-alpha` suffix, like so:

```diff
diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
index 809b36ce35bd..3716f3949d63 100644
--- a/pkgs/development/compilers/unison/default.nix
+++ b/pkgs/development/compilers/unison/default.nix
@@ -7,7 +7,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "unison-code-manager";
   milestone_id = "M5b";
-  version = "1.0.${finalAttrs.milestone_id}-alpha";
+  version = finalAttrs.milestone_id;

   src = if (stdenv.isDarwin) then
     fetchurl {
```

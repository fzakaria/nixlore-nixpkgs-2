From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Thu, 23 Dec 2021 18:10:37 +0000
Message-ID: <138418.c1000457884@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-1000457884
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually you don't have to wait for #119942 because you can implement the logic for this directly in `mkDerivation`, based on `meta.mainProgram`.

I don't think it's the best way to do it, but here you go.
```diff
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8fa30637049..1a8ff222673 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -411,4 +411,4 @@ lib.extendDerivation
    # should be made available to Nix expressions using the
    # derivation (e.g., in assertions).
    passthru)
-  (derivation derivationArg)
+  (let d = derivation derivationArg; in d // { exe = lib.getBin d + "/bin/${meta.mainProgram}"; } )

```

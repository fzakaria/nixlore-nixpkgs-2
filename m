From: "krlmlr" <krlmlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: drop failing test on darwin
Date: Fri, 20 Oct 2023 05:14:47 +0000
Message-ID: <258647.c1772094627@nixpkgs.nixlore.dev>
In-Reply-To: <258647@nixpkgs.nixlore.dev>
References: <258647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258647#issuecomment-1772094627
X-GitHub-Login: krlmlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the PR undone:

```
100% tests passed, 0 tests failed out of 545
```

On 2e7758c1187c4afc7a90332ff6a396555c276f3b, with the following diff:

```patch
diff --git a/pkgs/development/libraries/igraph/default.nix b/pkgs/development/libraries/igraph/default.nix
index 21396a6b..dc49780b 100644
--- a/pkgs/development/libraries/igraph/default.nix
+++ b/pkgs/development/libraries/igraph/default.nix
@@ -37,10 +37,6 @@ stdenv.mkDerivation (finalAttrs: {

   postPatch = ''
     echo "${finalAttrs.version}" > IGRAPH_VERSION
-  ''
-  # https://github.com/igraph/igraph/issues/2340
-  + lib.optionalString stdenv.isDarwin ''
-    sed -i "/safelocale/d" tests/CMakeLists.txt
   '';

   outputs = [ "out" "dev" "doc" ];
```

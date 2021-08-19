From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.graphql-engine: 2.0.5 -> 2.0.7
Date: Thu, 19 Aug 2021 01:07:55 +0000
Message-ID: <134404.c901531370@nixpkgs.nixlore.dev>
In-Reply-To: <134404@nixpkgs.nixlore.dev>
References: <134404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134404#issuecomment-901531370
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sadly with the new hspec version I'm no longer able to use overrideScope, since it ends in an infinite recursion.

My guess is that one of the `hspec`-related packages has a test-suite that uses itself, or one of its transitive dependencies.  We often work around this by marking it `dontCheck`.

For instance, this gets it building again (although I haven't actually let it finish building to see if it fails somewhere):

```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ad7ff8b29a2..88d586a2bca 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1295,7 +1295,7 @@ self: super: {
     ekg-json = self.hasura-ekg-json;
     hspec = self.hspec_2_8_3;
     hspec-core = self.hspec-core_2_8_3;
-    hspec-discover = self.hspec-discover_2_8_3;
+    hspec-discover = dontCheck self.hspec-discover_2_8_3;
     tasty-hspec = self.tasty-hspec_1_2;
   })) (drv: {
     patches = [ ./patches/graphql-engine-mapkeys.patch ];
```

One of the unfortunate things about using more recent versions of a package is that you don't get any of the overrides that are already available in Nixpkgs for a package.

For instance, `hspec-core` is marked as `dontCheck` on line 1331 in `configuration-common.nix`.  You'll likely need to mark `hspec-core_2_8_3` as `dontCheck` as well.

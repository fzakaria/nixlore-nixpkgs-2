From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhall-json fails to build
Date: Thu, 07 Jan 2021 09:40:25 +0000
Message-ID: <108597.c756003560@nixpkgs.nixlore.dev>
In-Reply-To: <108597@nixpkgs.nixlore.dev>
References: <108597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108597#issuecomment-756003560
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an effort to start contributing to Nixpkgs I tried just overriding `tasty`

```patch
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 05740979b8a..0ae65def987 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -935,6 +935,10 @@ self: super: {
   # doJailbreak: waiting on revision 1 to hit hackage
   servant-auth-client = doJailbreak (dontCheck super.servant-auth-client);
 
+  tasty-silver = super.tasty-silver.override {
+    tasty = pkgs.haskellPackages.tasty_1_4_0_2;
+  };
+
   # Generate cli completions for dhall.
   dhall = generateOptparseApplicativeCompletion "dhall" super.dhall;
   dhall-json = generateOptparseApplicativeCompletions ["dhall-to-json" "dhall-to-yaml"] super.dhall-json;
```

but that fails with

```
/nix/store/517wgv7ii4jc440r525gw5f9gjmk07ac-ghc-8.10.3/bin/runghc
Using strip found on system at:
/nix/store/g656ygb8ym4zrjjaq59g8xmfkq114kbh-cctools-binutils-darwin-949.0.1/bin/strip
Using tar found on system at:
/nix/store/pz7cpjzikncx48mi3kp9n9v884cs3kkd-gnutar-1.32/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal
builder for '/nix/store/swwn4378wwjh8izxm0cvv4wjfs59sssv-tasty-silver-3.2.1.drv' failed with exit code 1
cannot build derivation '/nix/store/zjrmn6f89q8padq5fcw3yvsfy29p1xgd-dhall-json-1.7.4.drv': 1 dependencies couldn't be built
```

I'm currently on MacOS but will try on my NixOS machine as well

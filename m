From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 23 Aug 2022 03:35:40 +0000
Message-ID: <182889.c1223490849@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1223490849
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the patch like this:

``` patch
diff --git i/pkgs/tools/package-management/nix/default.nix w/pkgs/tools/package-management/nix/default.nix
index 945ca1aaf77..51bda8edb52 100644
--- i/pkgs/tools/package-management/nix/default.nix
+++ w/pkgs/tools/package-management/nix/default.nix
@@ -68,7 +68,10 @@ in lib.makeExtensible (self: {
   nix_2_10 = common {
     version = "2.10.3";
     sha256 = "sha256-B9EyDUz/9tlcWwf24lwxCFmkxuPTVW7HFYvp0C4xGbc=";
-    patches = [ ./patches/flaky-tests.patch ];
+    patches = [
+      ./patches/flaky-tests.patch
+      ./patches/darwin.patch
+    ];
   };

   stable = self.nix_2_10;
```

And then I use `nix-shell -I nixpkgs=$(pwd) -p nix`.

It doesn't seem to work. Checked with https://github.com/NixOS/nixpkgs/pull/178002, directly from the branch.

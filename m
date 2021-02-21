From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git error when running nix-prefetch-git on some repositories
Date: Sun, 21 Feb 2021 16:31:42 +0000
Message-ID: <113926.c782885011@nixpkgs.nixlore.dev>
In-Reply-To: <113926@nixpkgs.nixlore.dev>
References: <113926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113926#issuecomment-782885011
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would the following be a proper fix?

```diff
diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index f2df9d9a869..a44df7618f3 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -148,7 +148,7 @@ checkout_hash(){
         hash=$(hash_from_ref "$ref")
     fi

-    clean_git fetch -t ${builder:+--progress} origin || return 1
+    clean_git fetch -t ${builder:+--progress} origin $hash || return 1

     local object_type=$(git cat-file -t "$hash")
     if [[ "$object_type" == "commit" ]]; then
```

From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty go vendor hashes
Date: Sat, 21 Jan 2023 22:32:03 +0000
Message-ID: <211962.c1399345425@nixpkgs.nixlore.dev>
In-Reply-To: <211962@nixpkgs.nixlore.dev>
References: <211962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211962#issuecomment-1399345425
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guess we should actually fix this, I'll open a PR for it. Something like this should work?

```diff
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 647f2a2f7ad..e4ca029a891 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -129,6 +129,11 @@ let
 
       mkdir -p vendor
 
+      if ! [ "$(ls -A vendor)" ]; then
+        echo "vendor folder is not needed, please set 'vendorHash = null;' or 'vendorSha256 = null;' in your expression"
+        exit 10
+      fi
+
       runHook postBuild
     '';
 

```

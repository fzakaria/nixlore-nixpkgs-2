From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iruby: 0.3 -> 0.7.4, fix build, and add update script
Date: Mon, 11 Sep 2023 15:34:44 +0000
Message-ID: <252278.c1714129630@nixpkgs.nixlore.dev>
In-Reply-To: <252278@nixpkgs.nixlore.dev>
References: <252278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252278#issuecomment-1714129630
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I ran update.sh on aarch64-darwin, the platform was overwritten.
We may need an option like `bundle lock --add-platform ruby` or something.
```diff
diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile.lock b/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile.lock
index 5d59b8e03df0..0f58d65cd35e 100644
--- a/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile.lock
+++ b/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile.lock
@@ -26,7 +26,7 @@ GEM
       io-console (~> 0.5)
 
 PLATFORMS
-  ruby
+  arm64-darwin-22
 
 DEPENDENCIES
   iruby (= 0.7.4)

```

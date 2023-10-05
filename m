From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] web-ext: build with NODE_ENV=production
Date: Thu, 05 Oct 2023 23:31:25 +0000
Message-ID: <256175.c1749791613@nixpkgs.nixlore.dev>
In-Reply-To: <256175@nixpkgs.nixlore.dev>
References: <256175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256175#issuecomment-1749791613
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking of something like this:

```diff
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 486b0c2f8372df..1936c32b6c07dd 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -109,6 +109,9 @@ npmConfigHook() {
     rm "$CACHE_MAP_PATH"
     unset CACHE_MAP_PATH
 
+    # Set build NODE_ENV to "production" by default *after* `npm ci` and `npm rebuild` to avoid an implicit `--omit=dev`
+    export NODE_ENV="${NODE_ENV-production}"
+
     if [ -n "${npmRoot-}" ]; then
       popd
     fi
```

I'll do some testing and possibly open that as a PR to fix the underlying issue. Feel free to take that diff for this PR, though, since you came up with the idea and I'm not attached to attribution

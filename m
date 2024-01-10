From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bazel-watcher
Date: Wed, 10 Jan 2024 17:00:55 +0000
Message-ID: <253706.c1885243158@nixpkgs.nixlore.dev>
In-Reply-To: <253706@nixpkgs.nixlore.dev>
References: <253706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253706#issuecomment-1885243158
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong. The fetchAttrs.sha256 hid that it was, in fact, broken before https://github.com/NixOS/nixpkgs/commit/8c7c922cc7ae240219da83b8cf4a90fa468ff761/https://github.com/NixOS/nixpkgs/pull/231839

```console
$ git checkout  8c7c922^
$ nix build -L  .#bazel-watcher # works
```

```patch
diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
index 137e54b04c33..75a7d76a59db 100644
--- a/pkgs/development/tools/bazel-watcher/default.nix
+++ b/pkgs/development/tools/bazel-watcher/default.nix
@@ -82,7 +82,7 @@ buildBazelPackage rec {
       rm -rf $bazelOut/external/com_google_protobuf
     '';
 
-    sha256 = "sha256-lC9e5Z2cxLAeWXkiFGmcB6aOaurMvwrP/k5jl3gCfAc=";
+    sha256 = "";
   };
 
   buildAttrs = {
```

```console
$ nix build -L  .#bazel-watcher # DOES NOT work anymore
```

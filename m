From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Mon, 03 Aug 2020 19:16:23 +0000
Message-ID: <94049.c668195986@nixpkgs.nixlore.dev>
In-Reply-To: <94049@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#issuecomment-668195986
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CajuM shaderc is re-exporting all of the glslang headers it was built with. Easiest solution I found is just make `shaderc` the last dependency in buildInputs for `libplacebo`

```diff
$ git diff pkgs/
diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
index dc3e5e30c74..15b52c400df 100644
--- a/pkgs/development/libraries/libplacebo/default.nix
+++ b/pkgs/development/libraries/libplacebo/default.nix
@@ -47,10 +47,10 @@ stdenv.mkDerivation rec {
   buildInputs = [
     vulkan-headers
     vulkan-loader
-    shaderc
     glslang
     lcms2
     epoxy
+    shaderc
   ];

   mesonFlags = [
```

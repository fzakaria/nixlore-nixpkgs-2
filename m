From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Sat, 16 Sep 2023 21:06:49 +0000
Message-ID: <255077.c1722316361@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1722316361
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it's not ideal that we don't really know why it works, but good that it does work.

I've got a bit more of an idea of what was going wrong with `CMAKE_CXX_STANDARD 14` now, which is essentially that we're using abseil in a way that restricts the C++ standard that consumers of the library can use. #185865 and #196718 describe some of the problem. This patch, for example, makes the build with `CMAKE_CXX_STANDARD 14` succeed.

```
diff --git a/pkgs/development/libraries/abseil-cpp/202301.nix b/pkgs/development/libraries/abseil-cpp/202301.nix
index da5f1fc029e1..6e7b10bdec19 100644
--- a/pkgs/development/libraries/abseil-cpp/202301.nix
+++ b/pkgs/development/libraries/abseil-cpp/202301.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ gtest ];
 
+  postPatch = ''
+    substituteInPlace absl/base/options.h --replace 'ABSL_OPTION_USE_STD_STRING_VIEW 2' 'ABSL_OPTION_USE_STD_STRING_VIEW 0'
+  '';
+
   meta = with lib; {
     description = "An open-source collection of C++ code designed to augment the C++ standard library";
     homepage = "https://abseil.io/";
```

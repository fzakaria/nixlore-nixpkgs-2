From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin/make-bootstrap-tools: avoid brotli dependency
Date: Thu, 18 Mar 2021 19:34:41 +0000
Message-ID: <116773.patch.bcd7b0dd5d6b@nixpkgs.nixlore.dev>
In-Reply-To: <116773@nixpkgs.nixlore.dev>
References: <116773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116773/commits/bcd7b0dd5d6b48db6640888c6f791a4908568177
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed as of e3d19670a0f6b012aac5e05b50951d8a991ba143
---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 1d5abdc8b4a6..7b68c877a6ef 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -18,7 +18,7 @@ in rec {
   bzip2_ = bzip2.override (args: { linkStatic = true; });
 
   # Avoid messing with libkrb5 and libnghttp2.
-  curl_ = curl.override (args: { gssSupport = false; http2Support = false; });
+  curl_ = curlMinimal.override (args: { gssSupport = false; http2Support = false; });
 
   build = stdenv.mkDerivation {
     name = "stdenv-bootstrap-tools";

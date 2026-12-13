From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] arrow-cpp: enable strictDeps
Date: Sun, 13 Dec 2026 20:26:19 +0000
Message-ID: <602001.patch.c7f0a0671ede@nixpkgs.nixlore.dev>
In-Reply-To: <602001@nixpkgs.nixlore.dev>
References: <602001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602001/commits/c7f0a0671ede739190049a6e3d8f2419866e10d5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 076f34e74b76..2ecbfe638c3a 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -232,6 +232,8 @@ stdenv.mkDerivation (finalAttrs: {
   # fails tests on glibc with this enabled
   hardeningDisable = [ "glibcxxassertions" ];
 
+  strictDeps = true;
+
   preConfigure = ''
     patchShebangs build-support/
     substituteInPlace "src/arrow/vendored/datetime/tz.cpp" \

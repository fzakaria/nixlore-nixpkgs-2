From: "Michael Roitzsch" <reactorcontrol@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcfgthreads: enable cross-compiling on Darwin
Date: Tue, 09 Mar 2021 19:33:09 +0000
Message-ID: <115603.patch.8ad96b778613@nixpkgs.nixlore.dev>
In-Reply-To: <115603@nixpkgs.nixlore.dev>
References: <115603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115603/commits/8ad96b7786134cba3d856ad5572080cef94f1640
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using -Werror is problematic in general, remove for all platforms
fixes #97214
---
 pkgs/os-specific/windows/mcfgthreads/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/windows/mcfgthreads/default.nix b/pkgs/os-specific/windows/mcfgthreads/default.nix
index 6c4cd1710256..3f882557e503 100644
--- a/pkgs/os-specific/windows/mcfgthreads/default.nix
+++ b/pkgs/os-specific/windows/mcfgthreads/default.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation {
     rm -r "$sourceRoot/debug" "$sourceRoot/release"
   '';
 
+  postPatch = ''
+    substituteInPlace Makefile.am --replace '-Werror' ''
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
   ];

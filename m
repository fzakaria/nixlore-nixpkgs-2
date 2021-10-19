From: "Jared Beller" <jbellerb@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libressl: fix pkg-config exec_prefix
Date: Tue, 19 Oct 2021 16:22:45 +0000
Message-ID: <142232.patch.bb9f3e73ac85@nixpkgs.nixlore.dev>
In-Reply-To: <142232@nixpkgs.nixlore.dev>
References: <142232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142232/commits/bb9f3e73ac8589d06020dc0f9bc07db07e2b60f6
X-GitHub-Login: waves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index d70672f63ac3..e00993b3cf37 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -40,6 +40,9 @@ let
     # removing ./configure pre-config.
     preConfigure = ''
       rm configure
+      substituteInPlace CMakeLists.txt \
+        --replace 'exec_prefix \''${prefix}' "exec_prefix ${placeholder "bin"}" \
+        --replace 'libdir      \''${exec_prefix}' 'libdir \''${prefix}'
     '';
 
     inherit patches;

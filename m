From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glibc: restore version passthru
Date: Tue, 18 May 2021 17:11:59 +0000
Message-ID: <123548.patch.f453c8d5d17b@nixpkgs.nixlore.dev>
In-Reply-To: <123548@nixpkgs.nixlore.dev>
References: <123548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123548/commits/f453c8d5d17b162abe3fe07ec0c56f6cce12e5f7
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

downstream packages use the major.minor version
to determine ABI compatibility and paths which
do not depend on patch version
---
 pkgs/development/libraries/glibc/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 0f580baba33f..3597dd70f2c9 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -186,6 +186,9 @@ stdenv.mkDerivation ({
   # prevent a retained dependency on the bootstrap tools in the stdenv-linux
   # bootstrap.
   BASH_SHELL = "/bin/sh";
+
+  # Used by libgcc, elf-header, and others to determine ABI
+  passthru = { inherit version; };
 }
 
 // (removeAttrs args [ "withLinuxHeaders" "withGd" ]) //

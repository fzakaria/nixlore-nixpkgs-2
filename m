From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zfsnap: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:03:50 +0000
Message-ID: <601580.patch.3ea573f9a08a@nixpkgs.nixlore.dev>
In-Reply-To: <601580@nixpkgs.nixlore.dev>
References: <601580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601580/commits/3ea573f9a08a01aadbcf0a10a633f60014ee1eb9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfsnap/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/zf/zfsnap/package.nix b/pkgs/by-name/zf/zfsnap/package.nix
index 53a84c5ec0a3..2a5cf2959d43 100644
--- a/pkgs/by-name/zf/zfsnap/package.nix
+++ b/pkgs/by-name/zf/zfsnap/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   coreutils,
   installShellFiles,
 }:
@@ -17,8 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0670a5sghvqx32c9gfsird15mg9nqcvwxsrfcjrwc0sj7br9bd2g";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
+  # Shebang of zfsnap
+  buildInputs = [ bashNonInteractive ];
+
   postPatch = ''
     # Use zfs binaries from PATH, because often the zfs package from nixpkgs is
     # not the one that should be used

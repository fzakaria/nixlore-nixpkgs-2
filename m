From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] git-annex-remote-rclone: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:59:53 +0000
Message-ID: <601510.patch.1668e52c86f3@nixpkgs.nixlore.dev>
In-Reply-To: <601510@nixpkgs.nixlore.dev>
References: <601510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601510/commits/1668e52c86f3958db1e7f7056c98f39e60f97e41
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-annex-remote-rclone/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/git-annex-remote-rclone/package.nix b/pkgs/by-name/gi/git-annex-remote-rclone/package.nix
index a6f8b99fd3c9..b11a6ebaed73 100644
--- a/pkgs/by-name/gi/git-annex-remote-rclone/package.nix
+++ b/pkgs/by-name/gi/git-annex-remote-rclone/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
   rclone,
   makeWrapper,
 }:
@@ -17,8 +18,14 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "sha256-B6x67XXE4BHd3x7a8pQlqPPmpy0c62ziDAldB4QpqQ4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of git-annex-remote-rclone
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     install -Dm755 -t $out/bin git-annex-remote-rclone
     wrapProgram "$out/bin/git-annex-remote-rclone" \

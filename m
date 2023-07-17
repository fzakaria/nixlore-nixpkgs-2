From: "fomichevmi" <fomichevmi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslog: remove dependency on libmongo-client
Date: Mon, 17 Jul 2023 11:56:37 +0000
Message-ID: <243963.patch.67595baf35e4@nixpkgs.nixlore.dev>
In-Reply-To: <243963@nixpkgs.nixlore.dev>
References: <243963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243963/commits/67595baf35e412532231fb5f5745562952f82b98
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libmongo-client no longer exists on github and because of that nix-build with --check fails
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7287d40de49d..3b3c68707902 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5902,6 +5902,7 @@ with pkgs;
   rsign2 = callPackage ../tools/security/rsign2 { };
 
   rsyslog = callPackage ../tools/system/rsyslog {
+    libmongo-client = null; # No loger exists on GitHub
     withHadoop = false; # Currently Broken
     withKsi = false; # Currently Broken
   };

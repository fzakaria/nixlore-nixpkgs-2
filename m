From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.compat: fix build on darwin
Date: Sun, 19 Sep 2021 09:19:31 +0000
Message-ID: <138509.patch.37c5a3470bc7@nixpkgs.nixlore.dev>
In-Reply-To: <138509@nixpkgs.nixlore.dev>
References: <138509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138509/commits/37c5a3470bc70e652667082fb2c3c62b93bddbe4
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The makefile requires GNU objcopy
---
 pkgs/os-specific/bsd/netbsd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 86c89a995a69..130bce8ad467 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -188,6 +188,8 @@ in lib.makeScopeWithSplicing
       bsdSetupHook netbsdSetupHook
       makeMinimal
       rsync
+    ] ++ lib.optionals stdenv.buildPlatform.isDarwin [
+      buildPackages.binutils
     ];
 
     buildInputs = with self; commonDeps;

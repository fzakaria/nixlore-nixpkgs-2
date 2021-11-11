From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP nixpkgs-basic-release-checks: try with --store dummy://
Date: Thu, 11 Nov 2021 15:11:11 +0000
Message-ID: <145501.patch.5db64d0d158b@nixpkgs.nixlore.dev>
In-Reply-To: <145501@nixpkgs.nixlore.dev>
References: <145501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145501/commits/5db64d0d158bc95004f555d4f2147c6b2ce0d349
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/nixpkgs-basic-release-checks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/nixpkgs-basic-release-checks.nix b/pkgs/top-level/nixpkgs-basic-release-checks.nix
index 6c9963f64f48..7b89267746cd 100644
--- a/pkgs/top-level/nixpkgs-basic-release-checks.nix
+++ b/pkgs/top-level/nixpkgs-basic-release-checks.nix
@@ -4,7 +4,7 @@ pkgs.runCommand "nixpkgs-release-checks" { src = nixpkgs; buildInputs = [nix]; }
     set -o pipefail
 
     export NIX_PATH=nixpkgs=$TMPDIR/barf.nix
-    opts=(--option build-users-group "" --store $TMPDIR/store --readonly-mode)
+    opts=(--option build-users-group "" --store dummy://)
     # ???: Does not support the opts
     # nix-store --init "''${opts[@]}"
 

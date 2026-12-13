From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] netbsd.genassym: add bashNonInteractive for the genassym shebang
Date: Sun, 13 Dec 2026 20:08:04 +0000
Message-ID: <601990.patch.64b4cff5f65f@nixpkgs.nixlore.dev>
In-Reply-To: <601990@nixpkgs.nixlore.dev>
References: <601990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601990/commits/64b4cff5f65f155836096656b706f2f9df510070
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix b/pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix
index 9eed584b29ae..371a45c02ee5 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/genassym.nix
@@ -1,3 +1,7 @@
-{ mkDerivation }:
+{ mkDerivation, bashNonInteractive }:
 
-mkDerivation { path = "usr.bin/genassym"; }
+mkDerivation {
+  path = "usr.bin/genassym";
+
+  buildInputs = [ bashNonInteractive ]; # Shebang of bin/genassym
+}

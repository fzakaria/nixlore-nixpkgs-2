From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] netbsd.lorder: add bashNonInteractive for the lorder shebang
Date: Sun, 13 Dec 2026 20:08:03 +0000
Message-ID: <601990.patch.f636b82e766b@nixpkgs.nixlore.dev>
In-Reply-To: <601990@nixpkgs.nixlore.dev>
References: <601990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601990/commits/f636b82e766bafde29cbee311718e8eb5ffe9555
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix b/pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix
index b10b8caee2ff..087b791b085c 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/lorder.nix
@@ -1,4 +1,5 @@
 {
+  bashNonInteractive,
   mkDerivation,
   bsdSetupHook,
   netbsdSetupHook,
@@ -18,4 +19,6 @@ mkDerivation {
     mandoc
     groff
   ];
+
+  buildInputs = [ bashNonInteractive ]; # Shebang of bin/lorder
 }

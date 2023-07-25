From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] recoll: set meta.requiresBuildCanExecuteHost, stop abusing meta.broken
Date: Tue, 25 Jul 2023 06:04:20 +0000
Message-ID: <245322.patch.dc7b49d8ec3d@nixpkgs.nixlore.dev>
In-Reply-To: <245322@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322/commits/dc7b49d8ec3dac61c5b00a072f6825183b1a0d96
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/search/recoll/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 933b07a5d8b9..512801231c74 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -170,6 +170,6 @@ mkDerivation rec {
     maintainers = with maintainers; [ jcumming ehmry ];
 
     # `Makefile.am` assumes the ability to run the hostPlatform's python binary at build time
-    broken = withPython && (with stdenv; !buildPlatform.canExecute hostPlatform);
+    requiresBuildCanExecuteHost = withPython;
   };
 }

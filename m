From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] try to fix 'oil: Invalid applet name 'bash'.'
Date: Sat, 28 Nov 2020 14:47:01 +0000
Message-ID: <105233.patch.ef4659c5ad90@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233/commits/ef4659c5ad906273bdfdf1133f6541ff6280b8f0
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdebb812e6a4..1fb1399ceb69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8579,8 +8579,12 @@ in
     passthru.shellPath = "/bin/bash";
   } ''
     mkdir -p $out/bin
+    cat <<PROG > $out/bin/bash
+    #!${oil}/bin/osh
+    exec ${oil}/bin/osh "$@"
+    PROG
+    chmod +x "$out/bin/bash"
     ln -s ${oil}/bin/osh $out/bin/sh
-    ln -s ${oil}/bin/osh $out/bin/bash
   '';
 
   bash = lowPrio (burning-oil);

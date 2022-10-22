From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-output-monitor: set meta.mainProgram
Date: Sat, 22 Oct 2022 00:49:00 +0000
Message-ID: <197145.patch.a824a8ec3e94@nixpkgs.nixlore.dev>
In-Reply-To: <197145@nixpkgs.nixlore.dev>
References: <197145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197145/commits/a824a8ec3e942628f9046fcc281725883d60e18b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `error: unable to execute '/nix/store/arrb5j23znf00p1i0kvd9bmb7ddamlxx-nix-output-monitor-2.0.0.2/bin/nix-output-monitor': No such file or directory` with nix run
---
 pkgs/tools/nix/nix-output-monitor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/nix/nix-output-monitor/default.nix b/pkgs/tools/nix/nix-output-monitor/default.nix
index e0bde4d99119..9b3b0eebd91a 100644
--- a/pkgs/tools/nix/nix-output-monitor/default.nix
+++ b/pkgs/tools/nix/nix-output-monitor/default.nix
@@ -15,6 +15,7 @@
       chmod a+x $out/bin/nom-build
       installShellCompletion --zsh --name _nom-build completions/completion.zsh
     '';
+    mainProgram = "nom";
   };
 in
   justStaticExecutables

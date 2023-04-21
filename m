From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/systems: disable docs in qemu-user
Date: Fri, 21 Apr 2023 18:14:38 +0000
Message-ID: <227477.patch.06e8d82e9c74@nixpkgs.nixlore.dev>
In-Reply-To: <227477@nixpkgs.nixlore.dev>
References: <227477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227477/commits/06e8d82e9c74205ffa2fe4dda06c7430064243d2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

45M -> 31M
---
 lib/systems/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 7e6fa5ecfb4b..b2cb8848f08b 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -185,6 +185,7 @@ rec {
               pulseSupport = false;
               smbdSupport = false;
               seccompSupport = false;
+              enableDocs = false;
               hostCpuTargets = [ "${final.qemuArch}-linux-user" ];
             };
             wine = (pkgs.winePackagesFor "wine${toString final.parsed.cpu.bits}").minimal;

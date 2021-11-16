From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/minimal: disable command-not-found
Date: Tue, 16 Nov 2021 16:29:59 +0000
Message-ID: <146266.patch.115e6e7299bd@nixpkgs.nixlore.dev>
In-Reply-To: <146266@nixpkgs.nixlore.dev>
References: <146266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146266/commits/115e6e7299bd52b84fe4dc5315ef5758274b8b61
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reduces size by about 1M
---
 nixos/modules/profiles/minimal.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index f044e6f39ea5..e79b92723841 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -14,4 +14,6 @@ with lib;
   documentation.enable = mkDefault false;
 
   documentation.nixos.enable = mkDefault false;
+
+  programs.command-not-found.enable = mkDefault false;
 }

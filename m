From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tailscale: build with Go 1.16
Date: Sat, 01 May 2021 14:31:47 +0000
Message-ID: <121400.patch.03b8bd3e0f84@nixpkgs.nixlore.dev>
In-Reply-To: <121400@nixpkgs.nixlore.dev>
References: <121400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121400/commits/03b8bd3e0f8419cab39c95e1a271c27d96209fda
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale 1.8 requires a newer Go than what is currently the default
in NixOS 20.09.
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 594e470ae172..0b0cb88f602f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17136,7 +17136,9 @@ in
 
   syncserver = callPackage ../servers/syncserver { };
 
-  tailscale = callPackage ../servers/tailscale { };
+  tailscale = callPackage ../servers/tailscale {
+    buildGoModule = buildGo116Module;
+  };
 
   thanos = callPackage ../servers/monitoring/thanos { };
 

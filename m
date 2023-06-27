From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: build i915 driver
Date: Tue, 27 Jun 2023 10:01:19 +0000
Message-ID: <240089.patch.e6f2ec12f8c0@nixpkgs.nixlore.dev>
In-Reply-To: <240089@nixpkgs.nixlore.dev>
References: <240089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240089/commits/e6f2ec12f8c070720d844472653274f69ffc2c44
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out people still use those.

(cherry picked from commit 6802820e0624a66185b2d1bda2b8ba26dac0d18d)
---
 pkgs/development/libraries/mesa/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/mesa/generic.nix b/pkgs/development/libraries/mesa/generic.nix
index ea7c1cb8b7b5..9fc6a000332a 100644
--- a/pkgs/development/libraries/mesa/generic.nix
+++ b/pkgs/development/libraries/mesa/generic.nix
@@ -32,6 +32,7 @@
     ] ++ lib.optionals stdenv.hostPlatform.isx86 [
       "iris" # new Intel, could work on non-x86 with PCIe cards, but doesn't build as of 22.3.4
       "crocus" # Intel legacy, x86 only
+      "i915" # Intel extra legacy, x86 only
     ]
   else [ "auto" ]
 , vulkanDrivers ?

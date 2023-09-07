From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: disable pipewireSupport in qemu-user
Date: Thu, 07 Sep 2023 21:26:27 +0000
Message-ID: <253913.patch.5472b0807585@nixpkgs.nixlore.dev>
In-Reply-To: <253913@nixpkgs.nixlore.dev>
References: <253913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253913/commits/5472b08075855a32ae254ac4f4777e139100bebc
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option added in 5b0ed68c106c1cbe3b573f3d1ca8c73eb203e346

it causes infinite recursion in cross builds

There's a another inf rec that needs 6946977de0de845e69a805f179b96a87d17640fa which is in staging
---
 lib/systems/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 40a2c88f32b8..960f986beb31 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -224,6 +224,7 @@ rec {
               gtkSupport = false;
               sdlSupport = false;
               pulseSupport = false;
+              pipewireSupport = false;
               smbdSupport = false;
               seccompSupport = false;
               enableDocs = false;

From: "Donghang Lin" <donghanglin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: build with CGO_ENABLED=0
Date: Thu, 01 Jun 2023 18:43:07 +0000
Message-ID: <235436.patch.794f6f1f25e7@nixpkgs.nixlore.dev>
In-Reply-To: <235436@nixpkgs.nixlore.dev>
References: <235436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235436/commits/794f6f1f25e792cdac7b52c84c2c833a9feb7193
X-GitHub-Login: dhlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 0.36.0, fzf introduced several go libs that bring CGO dependencies if CGO is enabled.
This makes the final binary depend on several non deterministic glibc share libraries.
Fix with CGO_ENABLED=0 to make the final binary static.
---
 pkgs/tools/misc/fzf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
index 37b967667434..f9cbf8e3542a 100644
--- a/pkgs/tools/misc/fzf/default.nix
+++ b/pkgs/tools/misc/fzf/default.nix
@@ -44,6 +44,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-O6OjBbrVAxDQd27ar2mmFkU1XyVM2C8SJWJ54rgaf2s=";
 
+  CGO_ENABLED = 0;
+
   outputs = [ "out" "man" ];
 
   nativeBuildInputs = [ installShellFiles ];

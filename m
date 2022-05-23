From: "Josh Robson Chase" <josh@robsonchase.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] innernet: package systemd units
Date: Mon, 23 May 2022 15:17:29 +0000
Message-ID: <174135.patch.31c82b62ff71@nixpkgs.nixlore.dev>
In-Reply-To: <174135@nixpkgs.nixlore.dev>
References: <174135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174135/commits/31c82b62ff71115d93e5d71279229235d8f6099f
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/innernet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/innernet/default.nix b/pkgs/tools/networking/innernet/default.nix
index 6f7669ff6f7f..9c0ed203af40 100644
--- a/pkgs/tools/networking/innernet/default.nix
+++ b/pkgs/tools/networking/innernet/default.nix
@@ -37,6 +37,8 @@ rustPlatform.buildRustPackage rec {
     installManPage doc/innernet.8.gz
     installShellCompletion doc/innernet.completions.{bash,fish,zsh}
     installShellCompletion doc/innernet-server.completions.{bash,fish,zsh}
+    find . -regex '.*\.\(target\|service\)' | xargs install -Dt $out/lib/systemd/system
+    find $out/lib/systemd/system -type f | xargs sed -i "s|/usr/bin/innernet|$out/bin/innernet|"
   '';
 
   passthru.tests = {

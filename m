From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dockutil: execute pre and post install hooks
Date: Fri, 14 Jan 2022 22:46:58 +0000
Message-ID: <155052.patch.9d590022fd35@nixpkgs.nixlore.dev>
In-Reply-To: <155052@nixpkgs.nixlore.dev>
References: <155052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155052/commits/9d590022fd35ec2ae964d12ab4acb49a17feb9b1
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/dockutil/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
index 219fdcc76886..d0ef78ab18bb 100644
--- a/pkgs/os-specific/darwin/dockutil/default.nix
+++ b/pkgs/os-specific/darwin/dockutil/default.nix
@@ -18,8 +18,12 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     install -Dm755 usr/local/bin/dockutil -t $out/bin
+
+    runHook postInstall
   '';
 
   meta = with lib; {

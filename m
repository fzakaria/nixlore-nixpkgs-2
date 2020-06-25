From: "Conrad Mearns" <conradmearns@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] obsidian: fix version stripping
Date: Thu, 25 Jun 2020 00:56:57 +0000
Message-ID: <91454.patch.fc120e64369e@nixpkgs.nixlore.dev>
In-Reply-To: <91454@nixpkgs.nixlore.dev>
References: <91454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91454/commits/fc120e64369e190b864b816bb46b7e8932aea163
X-GitHub-Login: ConradMearns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/obsidian/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index b307112814e4..396a78451128 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -20,7 +20,7 @@ appimageTools.wrapType2 rec {
   '';
 
   # Strip version from binary name.
-  extraInstallCommands = "mv $out/bin/${name} $out/bin/${pname}";
+  extraInstallCommands = "mv $out/bin/{${name},${pname}}";
 
   meta = with lib; {
     description = "Obsidian is a powerful knowledge base that works on top of a local folder of plain text Markdown files.";

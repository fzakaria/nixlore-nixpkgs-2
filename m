From: "Conrad Mearns" <conradmearns@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] obsidian: strip version number from binary name
Date: Thu, 25 Jun 2020 00:56:56 +0000
Message-ID: <91454.patch.929581c2d32f@nixpkgs.nixlore.dev>
In-Reply-To: <91454@nixpkgs.nixlore.dev>
References: <91454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91454/commits/929581c2d32f884822b85d63477c26c3902e0074
X-GitHub-Login: ConradMearns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/obsidian/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 747c3fb5a0b2..b307112814e4 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -19,6 +19,9 @@ appimageTools.wrapType2 rec {
     export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
   '';
 
+  # Strip version from binary name.
+  extraInstallCommands = "mv $out/bin/${name} $out/bin/${pname}";
+
   meta = with lib; {
     description = "Obsidian is a powerful knowledge base that works on top of a local folder of plain text Markdown files.";
     homepage = "https://obsidian.md";

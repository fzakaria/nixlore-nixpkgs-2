From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unpackerr: properly report version number
Date: Fri, 04 Feb 2022 10:12:47 +0000
Message-ID: <158101.patch.b1f8e906e4cf@nixpkgs.nixlore.dev>
In-Reply-To: <158101@nixpkgs.nixlore.dev>
References: <158101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158101/commits/b1f8e906e4cfa8b3d5bd9e51e099a7f6baecacf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unpackerr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/unpackerr/default.nix b/pkgs/servers/unpackerr/default.nix
index c57ab4431d76..f0c55051fc84 100644
--- a/pkgs/servers/unpackerr/default.nix
+++ b/pkgs/servers/unpackerr/default.nix
@@ -15,6 +15,8 @@ buildGoModule rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ Cocoa WebKit ];
 
+  ldflags = [ "-s" "-w" "-X golift.io/version.Version=${version}" ];
+
   meta = with lib; {
     description = "Extracts downloads for Radarr, Sonarr, Lidarr - Deletes extracted files after import";
     homepage = "https://github.com/davidnewhall/unpackerr";

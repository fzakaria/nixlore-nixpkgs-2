From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] libpulseaudio: Avoid mass rebuild
Date: Fri, 15 Apr 2022 20:54:56 +0000
Message-ID: <168830.patch.db2864b5ea03@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/db2864b5ea0380bf9d9893628ffcbcecd3a5c7d9
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index e35c0e222c1b..7e7fb4400470 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -7,7 +7,8 @@
 
 , x11Support ? false
 
-, useSystemd ? !libOnly
+, # Remove `native ||` next mass rebuild
+  useSystemd ? stdenv.hostPlatform == stdenv.buildPlatform || !libOnly
 
 , # Whether to support the JACK sound system as a backend.
   jackaudioSupport ? false

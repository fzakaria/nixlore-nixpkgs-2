From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] pulseaudio: Don't depend on systemd when doing libonly
Date: Fri, 15 Apr 2022 20:54:55 +0000
Message-ID: <168830.patch.0652485d1579@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/0652485d15798ec1875080ee4df238313cf39795
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 664d9ef9f753..e35c0e222c1b 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -7,7 +7,7 @@
 
 , x11Support ? false
 
-, useSystemd ? true
+, useSystemd ? !libOnly
 
 , # Whether to support the JACK sound system as a backend.
   jackaudioSupport ? false

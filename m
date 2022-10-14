From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pulseaudio: Don't depend on systemd when doing libonly
Date: Fri, 14 Oct 2022 13:51:17 +0000
Message-ID: <195979.patch.f956b8b01a3d@nixpkgs.nixlore.dev>
In-Reply-To: <195979@nixpkgs.nixlore.dev>
References: <195979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195979/commits/f956b8b01a3d333875485279c7d9654d1c05c4c0
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 6b09105ef20a..0e926c0dced9 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -9,7 +9,7 @@
 
 , x11Support ? false
 
-, useSystemd ? stdenv.isLinux
+, useSystemd ? (stdenv.isLinux && !libOnly)
 
 , # Whether to support the JACK sound system as a backend.
   jackaudioSupport ? false

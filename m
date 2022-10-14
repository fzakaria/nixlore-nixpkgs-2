From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pulseaudio: Avoid mass rebuild
Date: Fri, 14 Oct 2022 13:51:18 +0000
Message-ID: <195979.patch.795e45054774@nixpkgs.nixlore.dev>
In-Reply-To: <195979@nixpkgs.nixlore.dev>
References: <195979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195979/commits/795e450547741d4b5fd057e3b6fae67150fddd85
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 0e926c0dced9..4889c6328600 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -9,7 +9,7 @@
 
 , x11Support ? false
 
-, useSystemd ? (stdenv.isLinux && !libOnly)
+, useSystemd ? (stdenv.isLinux && (!stdenv.hostPlatform == stdenv.buildPlatform || libOnly))
 
 , # Whether to support the JACK sound system as a backend.
   jackaudioSupport ? false

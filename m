From: "Reimund Klain" <reimund.klain@condevtec.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidgin-sipe: fix compile issue
Date: Sun, 18 Dec 2022 22:50:21 +0000
Message-ID: <206777.patch.d6b8b6e90d0c@nixpkgs.nixlore.dev>
In-Reply-To: <206777@nixpkgs.nixlore.dev>
References: <206777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206777/commits/d6b8b6e90d0cf91364fbdbd1ea4fa2b33220b89d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5b0c3786ed268c9eb638d622c2e2098ef2b892e)
---
 .../instant-messengers/pidgin-plugins/sipe/default.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/sipe/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/sipe/default.nix
index fa314e82dac8..a01477997047 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/sipe/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/sipe/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ intltool ];
   buildInputs = [ pidgin gmime libxml2 nss ];
+  configureFlags = [ "--without-dbus" ];
   enableParallelBuilding = true;
 
   postInstall = "ln -s \$out/lib/purple-2 \$out/share/pidgin-sipe";

From: "Reimund Klain" <reimund.klain@condevtec.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidgin-sipe: fix compile issue
Date: Fri, 16 Dec 2022 16:55:00 +0000
Message-ID: <206428.patch.d5b0c3786ed2@nixpkgs.nixlore.dev>
In-Reply-To: <206428@nixpkgs.nixlore.dev>
References: <206428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206428/commits/d5b0c3786ed268c9eb638d622c2e2098ef2b892e
X-GitHub-Login: reimundklain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

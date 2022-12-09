From: "Leorize" <leorize+oss@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] firewalld: fix default configuration lookup
Date: Fri, 09 Dec 2022 22:43:40 +0000
Message-ID: <205380.patch.9bbd2bc90c5a@nixpkgs.nixlore.dev>
In-Reply-To: <205380@nixpkgs.nixlore.dev>
References: <205380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205380/commits/9bbd2bc90c5aaab3dd546c37a5bffb11085a0dbb
X-GitHub-Login: alaviss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/firewalld/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/firewalld/default.nix b/pkgs/applications/networking/firewalld/default.nix
index b11c3d60c908..c5371ff03e9e 100644
--- a/pkgs/applications/networking/firewalld/default.nix
+++ b/pkgs/applications/networking/firewalld/default.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace src/firewall/config/__init__.py.in \
-      --replace "/usr/share" "$out/share"
+      --replace "/usr/share" "$out/share" \
+      --replace "/usr/lib/" "$out/lib/"
 
     for file in config/firewall-{applet,config}.desktop.in; do
       substituteInPlace $file \

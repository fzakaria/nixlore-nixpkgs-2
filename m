From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaru-theme: fix #91710
Date: Tue, 30 Jun 2020 23:15:43 +0000
Message-ID: <91901.patch.214d063d1a16@nixpkgs.nixlore.dev>
In-Reply-To: <91901@nixpkgs.nixlore.dev>
References: <91901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91901/commits/214d063d1a166bb53abd19e806df27f605807cce
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/yaru/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/themes/yaru/default.nix b/pkgs/data/themes/yaru/default.nix
index 2c3686f63d04..d91e44877dd0 100644
--- a/pkgs/data/themes/yaru/default.nix
+++ b/pkgs/data/themes/yaru/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
 
   postPatch = "patchShebangs .";
 
+  postInstall = "ln -s $out/share/gnome-shell/theme/Yaru $out/share/themes/Yaru/gnome-shell";
+
   meta = with stdenv.lib; {
     description = "Ubuntu community theme 'yaru' - default Ubuntu theme since 18.10";
     homepage = https://github.com/ubuntu/yaru;

From: "Arnar Gauti Ingason" <arnarg@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.jump: fix ruby dependency
Date: Wed, 02 Dec 2020 21:30:05 +0000
Message-ID: <105733.patch.ceb215e62558@nixpkgs.nixlore.dev>
In-Reply-To: <105733@nixpkgs.nixlore.dev>
References: <105733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105733/commits/ceb215e62558d6fdb6f70bef982e49b57e1d427d
X-GitHub-Login: arnarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 59f649f939ca..752966767a13 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -208,6 +208,10 @@ in rec {
       rev = "416f613d3eaadbe1f6f9eda77c49430527ebaffb";
       sha256 = "1xbzdyhsgaq2in0f8f491gwjmx6cxpkf2c35d2dk0kg4jfs505sz";
     };
+    postInstall = ''
+      sed -i -e 's|ruby|${pkgs.ruby}/bin/ruby|g' $target/scripts/tmux-jump.sh
+    '';
+    dependencies = [ pkgs.ruby ];
 
     meta = with stdenv.lib; {
       homepage = "https://github.com/schasse/tmux-jump";

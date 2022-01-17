From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: link zsh-5.8 to zsh
Date: Mon, 17 Jan 2022 14:58:20 +0000
Message-ID: <155383.patch.7c2623919986@nixpkgs.nixlore.dev>
In-Reply-To: <155383@nixpkgs.nixlore.dev>
References: <155383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155383/commits/7c26239199860f233534e92c5e9fc4282dd6eb37
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
index 71f95472bb44..29cc8ed3aeba 100644
--- a/pkgs/shells/zsh/default.nix
+++ b/pkgs/shells/zsh/default.nix
@@ -88,6 +88,9 @@ EOF
       ${lib.getBin buildPackages.zsh}/bin/zsh -c "zcompile $out/etc/zprofile"
     ''}
     mv $out/etc/zprofile $out/etc/zprofile_zwc_is_used
+
+    # save space by linking the two zsh programs
+    ln -sf $out/bin/zsh $out/bin/zsh-${version}
   '';
   # XXX: patch zsh to take zwc if newer _or equal_
 

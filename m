From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: add nixosTests zsh-history & oh-my-zsh to passthru.tests
Date: Sat, 30 Apr 2022 21:41:34 +0000
Message-ID: <171060.patch.eed39222af7a@nixpkgs.nixlore.dev>
In-Reply-To: <171060@nixpkgs.nixlore.dev>
References: <171060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171060/commits/eed39222af7ac971196e61ac7bfc22f183dab805
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
index 5a2c0d050ce0..529170875117 100644
--- a/pkgs/shells/zsh/default.nix
+++ b/pkgs/shells/zsh/default.nix
@@ -10,7 +10,10 @@
 , texinfo
 , ncurses
 , pcre
-, buildPackages }:
+, buildPackages
+
+, nixosTests
+}:
 
 let
   version = "5.8.1";
@@ -102,5 +105,8 @@ EOF
 
   passthru = {
     shellPath = "/bin/zsh";
+    tests = {
+      inherit (nixosTests) zsh-history oh-my-zsh;
+    };
   };
 }

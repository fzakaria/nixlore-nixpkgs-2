From: "A1ca7raz" <7345998+A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird: add libcanberra to libs to fix notification sound
Date: Mon, 02 Oct 2023 12:30:08 +0000
Message-ID: <258577.patch.64b870f0e297@nixpkgs.nixlore.dev>
In-Reply-To: <258577@nixpkgs.nixlore.dev>
References: <258577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258577/commits/64b870f0e29710fd4455207089283c6d44f72e03
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 12924180c25c..123d597031cd 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -85,7 +85,8 @@ let
             ++ lib.optional jackSupport libjack2
             ++ lib.optional smartcardSupport opensc
             ++ lib.optional (cfg.speechSynthesisSupport or false) speechd
-            ++ pkcs11Modules;
+            ++ pkcs11Modules
+            ++ gtk_modules;
       gtk_modules = [ libcanberra-gtk3 ];
 
       launcherName = "${applicationName}${nameSuffix}";

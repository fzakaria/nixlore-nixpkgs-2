From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] notmuch: respect withEmacs argument
Date: Fri, 20 Nov 2020 19:12:37 +0000
Message-ID: <104407.patch.b1192a7912dc@nixpkgs.nixlore.dev>
In-Reply-To: <104407@nixpkgs.nixlore.dev>
References: <104407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104407/commits/b1192a7912dc8d9c83ca425c49fe8161fa207b57
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index a9a82dc67c00..7a756d5371e3 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -83,8 +83,8 @@ stdenv.mkDerivation rec {
   checkTarget = "test";
   checkInputs = [
     which dtach openssl bash
-    gdb man emacs
-  ];
+    gdb man
+  ] ++ optional (withEmacs) [ emacs ];
 
   installTargets = [ "install" "install-man" "install-info" ];
 

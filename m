From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aerc: wrap aerc with gnupg included for encryption
Date: Sun, 08 Oct 2023 22:44:35 +0000
Message-ID: <259861.patch.455381e9e979@nixpkgs.nixlore.dev>
In-Reply-To: <259861@nixpkgs.nixlore.dev>
References: <259861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259861/commits/455381e9e97996c9ec520b656afd5cd28874de54
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aerc has an option to use an external gpg implementation for encryption
etc. It does then look for gpg in the path, which needs us gnupg
wrapped.
---
 pkgs/applications/networking/mailreaders/aerc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
index 1a0d765b8972..63e339f09183 100644
--- a/pkgs/applications/networking/mailreaders/aerc/default.nix
+++ b/pkgs/applications/networking/mailreaders/aerc/default.nix
@@ -8,6 +8,7 @@
 , w3m
 , dante
 , gawk
+, gnupg
 , testers
 , aerc
 , fetchpatch
@@ -70,7 +71,7 @@ buildGoModule rec {
 
   postFixup = ''
     wrapProgram $out/bin/aerc \
-      --prefix PATH ":" "${lib.makeBinPath [ ncurses ]}"
+      --prefix PATH ":" "${lib.makeBinPath [ ncurses gnupg ]}"
     wrapProgram $out/libexec/aerc/filters/html \
       --prefix PATH ":"  ${lib.makeBinPath [ w3m dante ]}
     wrapProgram $out/libexec/aerc/filters/html-unsafe \

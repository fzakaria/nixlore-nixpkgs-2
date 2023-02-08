From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] remove useless cargo test flags
Date: Wed, 08 Feb 2023 16:05:48 +0000
Message-ID: <215330.patch.69978dcb2ac0@nixpkgs.nixlore.dev>
In-Reply-To: <215330@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330/commits/69978dcb2ac037329999747b9105b91031b30084
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/himalaya/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
index fc31c5efd487..96b5b9bbcac4 100644
--- a/pkgs/applications/networking/mailreaders/himalaya/default.nix
+++ b/pkgs/applications/networking/mailreaders/himalaya/default.nix
@@ -42,10 +42,6 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optional withNotmuchBackend "notmuch-backend"
     ++ lib.optional withSmtpSender "smtp-sender";
 
-  # TODO: remove me once this issue is fixed:
-  # https://todo.sr.ht/~soywod/pimalaya/36
-  cargoTestFlags = [ "--lib" ];
-
   postInstall = lib.optionalString installManPages ''
     mkdir -p $out/man
     $out/bin/himalaya man $out/man

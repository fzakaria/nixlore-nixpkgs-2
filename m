From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] himalaya: remove sha256 prefixes
Date: Mon, 01 May 2023 16:22:49 +0000
Message-ID: <229320.patch.29ab2ff6bbfd@nixpkgs.nixlore.dev>
In-Reply-To: <229320@nixpkgs.nixlore.dev>
References: <229320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229320/commits/29ab2ff6bbfdaaaf36a7e26aed88d88f03a3975c
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/himalaya/default.nix             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
index fce31144da31..72fb01957b50 100644
--- a/pkgs/applications/networking/mailreaders/himalaya/default.nix
+++ b/pkgs/applications/networking/mailreaders/himalaya/default.nix
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage rec {
     owner = "soywod";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-HmH4qL70ii8rS8OeUnUxsy9/wMx+f2SBd1AyRqlfKfc=";
+    sha256 = "HmH4qL70ii8rS8OeUnUxsy9/wMx+f2SBd1AyRqlfKfc=";
   };
 
-  cargoSha256 = "sha256-NJFOtWlfKZRLr9vvDvPQjpT4LGMeytk0JFJb0r77bwE=";
+  cargoSha256 = "NJFOtWlfKZRLr9vvDvPQjpT4LGMeytk0JFJb0r77bwE=";
 
   nativeBuildInputs = [ ]
     ++ lib.optional (installManPages || installShellCompletions) installShellFiles
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optional withNativeTlsVendored "native-tls-vendored"
     ++ lib.optional withImapBackend "imap-backend"
     ++ lib.optional withNotmuchBackend "notmuch-backend"
-'    ++ lib.optional withSmtpSender "smtp-sender";
+    ++ lib.optional withSmtpSender "smtp-sender";
 
   postInstall = lib.optionalString installManPages ''
     mkdir -p $out/man

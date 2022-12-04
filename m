From: "archer-65" <mario.liguori.056@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] notmuch-mailmover: correct hash
Date: Sun, 04 Dec 2022 14:44:09 +0000
Message-ID: <204485.patch.a8070becc753@nixpkgs.nixlore.dev>
In-Reply-To: <204485@nixpkgs.nixlore.dev>
References: <204485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204485/commits/a8070becc753fca3701d8b02c06b24a33dae760e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c9ab688dd3a33b2be3ad172eea21818bc8bd521)
---
 .../networking/mailreaders/notmuch/notmuch-mailmover.nix   | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix b/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
index 73bb50a0fe40..04af1a4ae6d7 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
@@ -1,4 +1,5 @@
 {
+  notmuch,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -12,10 +13,12 @@ rustPlatform.buildRustPackage rec {
     owner = "michaeladler";
     repo = pname;
     rev = "v${version}";
-    sha256 = lib.fakeSha256;
+    sha256 = "sha256-b2Q1JcXIp56Niv5kdPgQSM91e8hPPdyhWIG4f7kQn78=";
   };
 
-  cargoSha256 = lib.fakeSha256;
+  buildInputs = [notmuch];
+
+  cargoSha256 = "sha256-AW0mCdQN3WJhSErJ/MqnNIsRX+C6Pb/zHCQh7v/70MU=";
 
   meta = with lib; {
     description = "Application to assign notmuch tagged mails to IMAP folders";

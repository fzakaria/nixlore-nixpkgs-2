From: "Alina" <lastfuture@lastfuture.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] correct key name in output of ssh-keygen command
Date: Wed, 29 Mar 2023 11:57:25 +0000
Message-ID: <223737.patch.1688e959bad8@nixpkgs.nixlore.dev>
In-Reply-To: <223737@nixpkgs.nixlore.dev>
References: <223737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223737/commits/1688e959bad819087fb2f257442982087db4adec
X-GitHub-Login: alinanorakari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the ssh-keygen example specifies `example-key` as the name for the key in the command line, then uses `test-key` in the example output. That's not the output that would be generated from executing the command and it's probably a remnant of a previous version of this example. Later in the example for the filesystem configuration, example-key is used as expected.
---
 nixos/doc/manual/configuration/sshfs-file-systems.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/configuration/sshfs-file-systems.section.md b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
index d8c9dea6c337..a280961c4193 100644
--- a/nixos/doc/manual/configuration/sshfs-file-systems.section.md
+++ b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
@@ -26,8 +26,8 @@ To create a new key without a passphrase you can do:
 ```ShellSession
 $ ssh-keygen -t ed25519 -P '' -f example-key
 Generating public/private ed25519 key pair.
-Your identification has been saved in test-key
-Your public key has been saved in test-key.pub
+Your identification has been saved in example-key
+Your public key has been saved in example-key.pub
 The key fingerprint is:
 SHA256:yjxl3UbTn31fLWeyLYTAKYJPRmzknjQZoyG8gSNEoIE my-user@workstation
 ```

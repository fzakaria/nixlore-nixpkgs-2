From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dovecot: add the dovecot NixOS test to passthru.tests
Date: Mon, 04 Jan 2021 16:41:52 +0000
Message-ID: <108405.patch.843b063c8174@nixpkgs.nixlore.dev>
In-Reply-To: <108405@nixpkgs.nixlore.dev>
References: <108405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108405/commits/843b063c8174c521941d0eeb3c4811f54897d10e
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we already had some test we might as well add the test for that
exact package to the tests attribute set. After all that should be what
(primarily) tests dovecot.

(cherry picked from commit 4fee20e267be4f5758401c98098a20f1c146530d)
---
 pkgs/servers/mail/dovecot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index 70184729f76e..adfd2c778066 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -89,5 +89,6 @@ stdenv.mkDerivation rec {
   };
   passthru.tests = {
     opensmtpd-interaction = nixosTests.opensmtpd;
+    inherit (nixosTests) dovecot;
   };
 }

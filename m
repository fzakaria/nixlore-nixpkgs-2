From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/prosody: Ensure the TLS certificate is still valid
Date: Thu, 13 May 2021 17:58:22 +0000
Message-ID: <122871.patch.6387e18105f1@nixpkgs.nixlore.dev>
In-Reply-To: <122871@nixpkgs.nixlore.dev>
References: <122871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122871/commits/6387e18105f1df8420a6e4f0cb78cd6702b74e6d
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 20.09 has been out for so long that the certificate that is built
for the test is not longer valid. The build has never been reexecuted
since the last stdenv/openssl rebuild and is thus expired.

By setting the expiry time on +100y this should be valid enough for all
the use cases that might arise for 20.09. If you, in 2121, end up here
because the certificate is no longer valid: I am not sorry for whatever
it is you are doing. I would have hoped the world has either entirely
ran out of energy sources or this project to have been abandoned long
ago. If you want to get this to build again: Just add a whitespace to
the openssl invocation.
---
 nixos/tests/xmpp/prosody.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/xmpp/prosody.nix b/nixos/tests/xmpp/prosody.nix
index 2eb06d88287f..96a72e5bf368 100644
--- a/nixos/tests/xmpp/prosody.nix
+++ b/nixos/tests/xmpp/prosody.nix
@@ -1,6 +1,6 @@
 let
   cert = pkgs: pkgs.runCommandNoCC "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
-    openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -subj '/CN=example.com/CN=uploads.example.com/CN=conference.example.com'
+    openssl req -x509 -days ${toString (365 * 100)} -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -subj '/CN=example.com/CN=uploads.example.com/CN=conference.example.com'
     mkdir -p $out
     cp key.pem cert.pem $out
   '';

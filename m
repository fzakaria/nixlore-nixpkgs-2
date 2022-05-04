From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/matrix-appservice-irc: disable registration verification
Date: Wed, 04 May 2022 09:05:01 +0000
Message-ID: <171510.patch.cffe01aab550@nixpkgs.nixlore.dev>
In-Reply-To: <171510@nixpkgs.nixlore.dev>
References: <171510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171510/commits/cffe01aab550d9667c3acbf86564f45b64ff632a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test would previously error out like this:

> synapse_homeserver[1155]: synapse.config._base.ConfigError: You have
> enabled open registration without any verification. This is a known
> vector for spam and abuse. If you would like to allow public
> registration, please consider adding email, captcha, or token-based
> verification. Otherwise this check can be removed by setting the
> `enable_registration_without_verification` config option to `true`.

(cherry picked from commit 1d2a0b801a8c5aad8d7d302df661a16142eddc7d)
---
 nixos/tests/matrix-appservice-irc.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
index e1da410af060..7f332bda9b1d 100644
--- a/nixos/tests/matrix-appservice-irc.nix
+++ b/nixos/tests/matrix-appservice-irc.nix
@@ -19,6 +19,11 @@ import ./make-test-python.nix ({ pkgs, ... }:
 
             enable_registration = true;
 
+            extraConfig = ''
+              # don't use this in production, always use some form of verification
+              enable_registration_without_verification: true
+            '';
+
             listeners = [
               # The default but tls=false
               {

From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_openssh:_don=E2=80=99t_include_fido2_on_musl?=
Date: Thu, 25 Jun 2020 07:45:44 +0000
Message-ID: <91470.patch.ec75f825876c@nixpkgs.nixlore.dev>
In-Reply-To: <91470@nixpkgs.nixlore.dev>
References: <91470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91470/commits/ec75f825876c493d7f09fdea5a65c1139fade67b
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libselinux pulls in openssh transitively, so can’t use fido here

Fixes #89246

(cherry picked from commit 59616b291d60886606ca300c20107722f284cdf7)
---
 pkgs/tools/networking/openssh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index dd0151c89dac..7429472ffc24 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -5,7 +5,7 @@
 , withGssapiPatches ? false
 , kerberos
 , libfido2
-, withFIDO ? stdenv.hostPlatform.isUnix
+, withFIDO ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isMusl
 , linkOpenssl? true
 }:
 

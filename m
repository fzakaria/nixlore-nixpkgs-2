From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: disable kerberos support on armv6l
Date: Fri, 25 Dec 2020 13:57:57 +0000
Message-ID: <107576.patch.aca4ecaee606@nixpkgs.nixlore.dev>
In-Reply-To: <107576@nixpkgs.nixlore.dev>
References: <107576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107576/commits/aca4ecaee6068a4f4553b5b18bbded7e92d64f9c
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build of `pkgsCross.raspberryPi.openssh`.

Apparently, the kerberos stuff doesn't work on armv6l.
---
 pkgs/tools/networking/openssh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index c9e75f39e9b8..6ff0c82441a2 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -9,7 +9,7 @@
 , autoreconfHook
 , etcDir ? null
 , hpnSupport ? false
-, withKerberos ? true
+, withKerberos ? (stdenv.hostPlatform.system != "armv6l-linux")
 , withGssapiPatches ? false
 , kerberos
 , libfido2

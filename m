From: "andr1an" <halavshik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nixos-generate-config: resolve abspath to root
Date: Sun, 20 Feb 2022 09:11:02 +0000
Message-ID: <161034.patch.00487b5a87cf@nixpkgs.nixlore.dev>
In-Reply-To: <161034@nixpkgs.nixlore.dev>
References: <161034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161034/commits/00487b5a87cff8c0970a64a040377949ffa11b1a
X-GitHub-Login: andr1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-generate-config.pl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 57aef50a0f6b..1a9b1d061cf1 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -52,6 +52,7 @@ for (my $n = 0; $n < scalar @ARGV; $n++) {
         $rootDir = $ARGV[$n];
         die "$0: ‘--root’ requires an argument\n" unless defined $rootDir;
         $rootDir =~ s/\/*$//; # remove trailing slashes
+        $rootDir = File::Spec->rel2abs($rootDir); # resolve absolute path
     }
     elsif ($arg eq "--force") {
         $force = 1;

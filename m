From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] switch-to-configuration: pass ARGV to main function
Date: Thu, 02 Sep 2021 14:25:11 +0000
Message-ID: <136478.patch.67fe00e5ec52@nixpkgs.nixlore.dev>
In-Reply-To: <136478@nixpkgs.nixlore.dev>
References: <136478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136478/commits/67fe00e5ec52bf4a0108606235b68d77de2e3bfa
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/switch-to-configuration.pl | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 7581aa7dada1..947f99b5efab 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -108,7 +108,7 @@ sub fingerprintUnit {
 }
 
 sub main {
-    my $action = shift @ARGV;
+    my $action = shift;
 
     # FIXME: maybe we should use /proc/1/exe to get the current systemd.
     my $curSystemd = abs_path("/run/current-system/sw/bin");
@@ -498,4 +498,4 @@ EOF
     exit $res;
 }
 
-main
+main(@ARGV);

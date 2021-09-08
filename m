From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/switch-to-configuration: Drop the environment
Date: Wed, 08 Sep 2021 18:23:49 +0000
Message-ID: <137121.patch.8323ef42084e@nixpkgs.nixlore.dev>
In-Reply-To: <137121@nixpkgs.nixlore.dev>
References: <137121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137121/commits/8323ef42084e5fb14267bf9279da4ff76a9eff72
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make configurations more pure and less influenced by
environment variables
---
 nixos/modules/system/activation/switch-to-configuration.pl | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index b7a062755296..cab988aea19d 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -20,6 +20,10 @@ my $reloadListFile = "/run/systemd/reload-list";
 
 my $action = shift @ARGV;
 
+# Prepare the environment
+foreach (keys %ENV) {
+    delete $ENV{$_} unless $_ eq "NIXOS_NO_SYNC";
+}
 if ("@localeArchive@" ne "") {
     $ENV{LOCALE_ARCHIVE} = "@localeArchive@";
 }

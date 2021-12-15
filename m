From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/switch-to-configuration: Make drop-ins less strict
Date: Wed, 15 Dec 2021 21:50:17 +0000
Message-ID: <150897.patch.aee10a8d13ee@nixpkgs.nixlore.dev>
In-Reply-To: <150897@nixpkgs.nixlore.dev>
References: <150897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150897/commits/aee10a8d13eeb47f7ab7812362a29a78a619d977
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of only allowing one single drop-in file and hardcoding its
name, we are now using a glob expansion instead which allows for
multiple drop-ins.
---
 nixos/modules/system/activation/switch-to-configuration.pl | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 3fbab8b94c93..b4628a1ad697 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -114,8 +114,7 @@ sub parseFstab {
 sub parseUnit {
     my ($filename) = @_;
     my $info = {};
-    parseKeyValues($info, read_file($filename)) if -f $filename;
-    parseKeyValues($info, read_file("${filename}.d/overrides.conf")) if -f "${filename}.d/overrides.conf";
+    parseKeyValues($info, read_file("$_")) for glob "${filename}{,.d/*.conf}";
     return $info;
 }
 
@@ -143,7 +142,9 @@ sub recordUnit {
 # absolute path as well.
 sub fingerprintUnit {
     my ($s) = @_;
-    return abs_path($s) . (-f "${s}.d/overrides.conf" ? " " . abs_path "${s}.d/overrides.conf" : "");
+    my @ret = ();
+    push(@ret, abs_path($_)) for glob "${s}{,.d/*.conf}";
+    return join(" ", @ret);
 }
 
 sub handleModifiedUnit {

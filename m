From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/setup-etc: Print warnings and order imports
Date: Mon, 15 May 2023 16:18:53 +0000
Message-ID: <232063.patch.1934a98c083d@nixpkgs.nixlore.dev>
In-Reply-To: <232063@nixpkgs.nixlore.dev>
References: <232063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232063/commits/1934a98c083ddbdb1600302d126acf94eeac7b87
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index 9db657c8bd1b..368e94c6e0ba 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -1,10 +1,12 @@
 #! @perl@/bin/perl
 
 use strict;
-use File::Find;
+use warnings;
+
+use File::Basename;
 use File::Copy;
+use File::Find;
 use File::Path;
-use File::Basename;
 use File::Slurp;
 
 my $etc = $ARGV[0] or die;

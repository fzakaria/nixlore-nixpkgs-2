From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/27] nixos/setup-etc: Print warnings and order imports
Date: Fri, 08 Apr 2022 12:26:07 +0000
Message-ID: <167863.patch.c4739b68d097@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/c4739b68d097907aa660696a9b50a2a4a3ceaf02
X-GitHub-Login: cheriimoya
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

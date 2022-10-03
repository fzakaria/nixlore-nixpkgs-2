From: "Scott Bronson" <brons_github@rinspin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Sort the /etc/.clean file
Date: Mon, 03 Oct 2022 21:18:39 +0000
Message-ID: <194291.patch.4db7061162a1@nixpkgs.nixlore.dev>
In-Reply-To: <194291@nixpkgs.nixlore.dev>
References: <194291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194291/commits/4db7061162a10c7b4ec7cbe4bf07234f3c68ce3a
X-GitHub-Login: bronson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without sorting, the contents of /etc/.clean are likely to change on
every nixos-rebuild due to Perl's nondeterministic hash key ordering.
---
 nixos/modules/system/etc/setup-etc.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index be6b2d9ae71e..a048261a3df1 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -137,7 +137,7 @@ foreach my $fn (@oldCopied) {
 
 # Rewrite /etc/.clean.
 close CLEAN;
-write_file("/etc/.clean", map { "$_\n" } @copied);
+write_file("/etc/.clean", map { "$_\n" } sort @copied);
 
 # Create /etc/NIXOS tag if not exists.
 # When /etc is not on a persistent filesystem, it will be wiped after reboot,

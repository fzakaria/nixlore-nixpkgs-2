From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] nixos/setup-etc: Add warnings if uid/gid not found
Date: Fri, 08 Apr 2022 12:26:29 +0000
Message-ID: <167863.patch.c46b584dceda@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/c46b584dceda737793bee1819d94aad865197e76
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index d80eddd01e9c..d84c2f80ba9f 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -136,10 +136,10 @@ sub make_symlinks {
 
             # uid could either be an uid or an username, this gets the uid
             if ($uid !~ /^\+/) {
-                $uid = getpwnam($uid);
+                $uid = getpwnam($uid) or warn("No user with name `$uid` found!");
             }
             if ($gid !~ /^\+/) {
-                $gid = getgrnam($gid);
+                $gid = getgrnam($gid) or warn("No group with name `$uid` found!");
             }
 
             chown(int($uid), int($gid), "$target.tmp") or warn("Chowning `$target` failed");

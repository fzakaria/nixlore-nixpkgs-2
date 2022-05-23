From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc: update contents to copyToRoot
Date: Mon, 23 May 2022 10:05:04 +0000
Message-ID: <174093.patch.6e254a6c353b@nixpkgs.nixlore.dev>
In-Reply-To: <174093@nixpkgs.nixlore.dev>
References: <174093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174093/commits/6e254a6c353b800234245daa071786bb5e6f44cd
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

contents is deprecated now, use the copyToRoot attribute.
---
 doc/builders/images/dockertools.section.md | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index 89b35841d755..d8deb6cfbc8c 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -326,8 +326,8 @@ Creating base files like `/etc/passwd` or `/etc/login.defs` is necessary for sha
 
 If your primary goal is providing a basic skeleton for user lookups to work,
 and/or a lesser privileged user, adding `pkgs.fakeNss` to
-`build*Image.contents` might be the better choice than a custom script running
-`useradd` and friends.
+the container image root might be the better choice than a custom script
+running `useradd` and friends.
 
 It provides a `/etc/passwd` and `/etc/group`, containing `root` and `nobody`
 users and groups.
@@ -343,9 +343,10 @@ to `bashInteractive` (as `/bin/sh` is configured as a shell).
 buildImage {
   name = "shadow-basic";
 
-  contents = [
-    binSh
-    fakeNss
-  ]
+  copyToRoot = pkgs.buildEnv {
+    name = "image-root";
+    paths = [ binSh pkgs.fakeNss ];
+    pathsToLink = [ "/bin" "/etc" "/var" ];
+  };
 }
 ```

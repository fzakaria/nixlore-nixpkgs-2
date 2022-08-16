From: "Alexo" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] dockerTools: update pullImage doc
Date: Tue, 16 Aug 2022 14:49:13 +0000
Message-ID: <186975.patch.5ed22440d6e7@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975/commits/5ed22440d6e7d51b27b751d77ac4beafa01a4846
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images/dockertools.section.md | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index 8cbc528cf628..4f3de325faba 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -236,14 +236,18 @@ Its parameters are described in the example below:
 
 ```nix
 pullImage {
+  # mandatory parameters
   imageName = "docker.io/library/busybox";
   imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
   sha256 = "sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=";
+
+  # optional parameters
   finalImageName = "docker.io/library/busybox";
   finalImageTag = "stable-uclibc";
   os = "linux";
-  arch ="arm";
+  arch = "arm";
   variant = "v7";
+  tlsVerify = true;
 }
 ```
 
@@ -269,10 +273,11 @@ pullImage {
 $ nix run nixpkgs.nix-prefetch-docker -c nix-prefetch-docker --image-name mysql --image-tag 5
 ```
 
-Since a given `imageName` may transparently refer to a manifest list of images which support multiple architectures and/or operating systems, you can supply the `--os` and `--arch` arguments to specify exactly which image you want. By default it will match the OS and architecture of the host the command is run on.
+Since a given `imageName` may transparently refer to a manifest list of images which support multiple architectures and/or operating systems, you can supply the `--os` and `--arch` arguments to specify exactly which image you want. By default the os will be set to `linux` and the arch to 
+`amd64`
 
 ```ShellSession
-$ nix-prefetch-docker --image-name mysql --image-tag 5 --arch x86_64 --os linux
+$ nix-prefetch-docker --image-name mysql --image-tag 5 --arch amd64 --os linux
 ```
 
 Desired image name and tag can be set using `--final-image-name` and `--final-image-tag` arguments:

From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] linuxPackages.virtualboxGuestAdditions: mark broken on Linux 5.17
Date: Tue, 22 Mar 2022 19:57:26 +0000
Message-ID: <165320.patch.affe451bc793@nixpkgs.nixlore.dev>
In-Reply-To: <165320@nixpkgs.nixlore.dev>
References: <165320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165320/commits/affe451bc79369251d0bfe2a3ab3edaefbb8b3c6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is slightly out of date, but 6.1.32 doesn't fix 5.17
compatibility either.

(cherry picked from commit 69af0d17174ee60f75e6e9f4d74c2152f4e7968e)
---
 .../virtualization/virtualbox/guest-additions/default.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index ad22fc4cc9f5..865dcad157bd 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -162,5 +162,6 @@ in stdenv.mkDerivation rec {
     license = "GPL";
     maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.linux;
+    broken = kernel.kernelAtLeast "5.17";
   };
 }

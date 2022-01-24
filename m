From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos: Explain system.build.installBootLoader's odd default
Date: Mon, 24 Jan 2022 12:42:20 +0000
Message-ID: <156503.patch.4800f308413d@nixpkgs.nixlore.dev>
In-Reply-To: <156503@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503/commits/4800f308413d03c39be5311ff63a218177af32df
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really approve of this solution, but documenting its
purpose was the least I could do for now.
---
 nixos/modules/system/activation/top-level.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index b1e0274cff10..c9fef33c9403 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -227,6 +227,9 @@ in
     system.build = tmpFixupSubmoduleBoundary {
       installBootLoader = mkOption {
         internal = true;
+        # "; true" => make the `$out` argument from switch-to-configuration.pl
+        #             go to `true` instead of `echo`, hiding the useless path
+        #             from the log.
         default = "echo 'Warning: do not know how to make this configuration bootable; please enable a boot loader.' 1>&2; true";
         description = ''
           A program that writes a bootloader installation script to the path passed in the first command line argument.

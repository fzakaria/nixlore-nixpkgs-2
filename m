From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] apptainer, singularity: unify the PATH prefix to defaultPath and wrapProgram
Date: Tue, 04 Apr 2023 17:37:16 +0000
Message-ID: <224683.patch.f6e7fccfa6b2@nixpkgs.nixlore.dev>
In-Reply-To: <224683@nixpkgs.nixlore.dev>
References: <224683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224683/commits/f6e7fccfa6b22fb8928fd1c3cf8401f7fef17e11
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use defaultPathInputs to control both path prefixes,
reducing the number of input lists to maintain.
---
 pkgs/applications/virtualization/singularity/generic.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index 3ef3d2bbf9b6..f35a7ddd692d 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -148,6 +148,7 @@ in
     bash
     coreutils
     cryptsetup # cryptsetup
+    fakeroot
     go
     privileged-un-utils
     squashfsTools # mksquashfs unsquashfs # Make / unpack squashfs image
@@ -195,10 +196,7 @@ in
     substituteInPlace "$out/bin/run-singularity" \
       --replace "/usr/bin/env ${projectName}" "$out/bin/${projectName}"
     wrapProgram "$out/bin/${projectName}" \
-      --prefix PATH : "${lib.makeBinPath [
-        fakeroot
-        squashfsTools # Singularity (but not Apptainer) expects unsquashfs from the host PATH
-      ]}"
+      --prefix PATH : "''${defaultPathInputs// /\/bin:}"
     # Make changes in the config file
     ${lib.optionalString enableNvidiaContainerCli ''
       substituteInPlace "$out/etc/${projectName}/${projectName}.conf" \

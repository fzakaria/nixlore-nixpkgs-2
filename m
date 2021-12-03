From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] dockerTools.streamLayeredImage: Make robust against cd in fakeRootCommands
Date: Fri, 03 Dec 2021 16:06:51 +0000
Message-ID: <148456.patch.77e8c73303aa@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/77e8c73303aa3a087f957893db3714540f7dd129
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 9a20df57777c..543087c12330 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -871,7 +871,7 @@ rec {
             ${optionalString enableFakechroot ''fakechroot chroot $PWD/old_out ''}fakeroot bash -c '
               source $stdenv/setup
               ${optionalString (!enableFakechroot) ''cd old_out''}
-              eval "$fakeRootCommands"
+              (eval "$fakeRootCommands")
               tar \
                 --sort name \
                 --numeric-owner --mtime "@$SOURCE_DATE_EPOCH" \

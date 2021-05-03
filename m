From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/busybox/default.nix
Date: Mon, 03 May 2021 08:14:01 +0000
Message-ID: <121578.patch.fc7e0cf32c27@nixpkgs.nixlore.dev>
In-Reply-To: <121578@nixpkgs.nixlore.dev>
References: <121578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121578/commits/fc7e0cf32c27cff92f2d0d8df6a5d65b677b0ceb
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/os-specific/linux/busybox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 869ca69bda92..63435e091689 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation rec {
   patches = [
     ./busybox-in-store.patch
     (fetchpatch {
+      name = "CVE-2021-28831.patch";
       url = "https://git.busybox.net/busybox/patch/?id=f25d254dfd4243698c31a4f3153d4ac72aa9e9bd";
       sha256 = "0y79flfbk45krwn963nnbqc21a88bsz4k4asqwvcnfk2lkciadxm";
     }) # TODO: Removing when bumping the version

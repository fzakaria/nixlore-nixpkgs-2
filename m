From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: Add patch to fix incorrect permissions on samba >= 2.0.5
Date: Fri, 12 Nov 2021 01:25:33 +0000
Message-ID: <145573.patch.70ad930d2b6f@nixpkgs.nixlore.dev>
In-Reply-To: <145573@nixpkgs.nixlore.dev>
References: <145573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145573/commits/70ad930d2b6fd9e334f1f97292e190730c87a561
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 4e0f459ac287..5c37d845fa2b 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -86,6 +86,14 @@ stdenv.mkDerivation rec {
   patches = [
     ./fix-qemu-ga.patch
     ./9p-ignore-noatime.patch
+    # Fix qemu writing `smb.conf` incorrectly, breaking
+    # `-net user,smb=/dir` mounts on samba >= 2.0.5.
+    # Remove when https://lists.gnu.org/archive/html/qemu-devel/2021-02/msg07156.html is merged and available
+    (fetchpatch {
+      name = "net-slirp-Fix-incorrect-permissions-on-samba-2.0.5.patch";
+      url = "https://github.com/nh2/qemu/commit/de30898a738bd073593d20930496ef63e54d62a3.patch";
+      sha256 = "14jwfip0l6y0i1sr14avn2di9w4748kla679p4qhb7xxvifgqdcj";
+    })
     # Cocoa clipboard support only works on macOS 10.14+
     (fetchpatch {
       url = "https://gitlab.com/qemu-project/qemu/-/commit/7e3e20d89129614f4a7b2451fe321cc6ccca3b76.diff";

From: "Alexander Foremny" <aforemny@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: fix armhf target
Date: Fri, 29 Jan 2021 11:00:29 +0000
Message-ID: <111145.patch.75e2f7ce6385@nixpkgs.nixlore.dev>
In-Reply-To: <111145@nixpkgs.nixlore.dev>
References: <111145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111145/commits/75e2f7ce6385bdb7097db942d1df4f20dfc90463
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #96921
---
 lib/systems/examples.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index e8cf15479c05..be87fb1d0694 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -131,6 +131,12 @@ rec {
   armhf-embedded = {
     config = "arm-none-eabihf";
     libc = "newlib";
+    # GCC8+ does not build without this
+    # (https://www.mail-archive.com/gcc-bugs@gcc.gnu.org/msg552339.html):
+    gcc = {
+      arch = "armv5t";
+      fpu = "vfp";
+    };
   };
 
   aarch64-embedded = {

From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] copy-modules-closure: add some docs
Date: Tue, 12 Jan 2021 09:19:15 +0000
Message-ID: <109094.patch.474641d59d83@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094/commits/474641d59d8310f1ef98cff54e3a55bba8fb7804
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kernel/copy-modules-closure/README.md     | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/build-support/kernel/copy-modules-closure/README.md

diff --git a/pkgs/build-support/kernel/copy-modules-closure/README.md b/pkgs/build-support/kernel/copy-modules-closure/README.md
new file mode 100644
index 000000000000..80613378e619
--- /dev/null
+++ b/pkgs/build-support/kernel/copy-modules-closure/README.md
@@ -0,0 +1,19 @@
+### copy-modules-closure
+
+# What?
+
+This program, when passed a set of kernel modules as arguments, computes the closure of these. It then copies all modules from that closure to a new location. That means that all modules that are required for the given ones to work will be contained in the generated closure.
+It also copies required firmware and generates an "insmod-list" file, which records the modules in the closure.
+
+# Why?
+
+This is used in NixOS to only include those modules in the initrd that the system actually needs.
+
+# Environment variables:
+
+* out : the output directory for the computed closure
+* firmware : the firmware is read from the "lib/firmware" subdir of this directory
+* version : the kernel version
+* kernel : the modules are read from the "lib/modules/$version" subdir of this directory
+* allowMissing (optional): set this variable to allow missing modules in the closure
+

From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] freebsd.less: let's try this
Date: Tue, 12 Sep 2023 18:29:45 +0000
Message-ID: <254801.patch.f77052e6b38e@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/f77052e6b38e0c2b468447ee21258b4176b8d356
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix | 1 +
 pkgs/os-specific/bsd/freebsd/less.nix    | 9 +++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/less.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index dbce42a9cc46..b5572619e8d1 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -69,6 +69,7 @@ lib.makeScope newScope (self: with self; {
   gencat = callPackage ./gencat.nix {};
   cp = callPackage ./cp.nix {};
   bin = callPackage ./bin.nix {};
+  less = callPackage ./less.nix {};
   libkvm = callPackage ./libkvm.nix {};
   libdl = callPackage ./libdl.nix {};
   libelf = callPackage ./libelf.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/less.nix b/pkgs/os-specific/bsd/freebsd/less.nix
new file mode 100644
index 000000000000..345a52b4e812
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/less.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, libncurses-tinfo, ... }:
+mkDerivation {
+  path = "usr.bin/less";
+  extraPaths = [
+    "contrib/less"
+  ];
+
+  buildInputs = [ libncurses-tinfo ];
+}

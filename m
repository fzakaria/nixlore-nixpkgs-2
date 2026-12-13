From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minimal-bootstrap.bash: fix the pipe size
Date: Sun, 13 Dec 2026 04:53:48 +0000
Message-ID: <601679.patch.00173d44247b@nixpkgs.nixlore.dev>
In-Reply-To: <601679@nixpkgs.nixlore.dev>
References: <601679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601679/commits/00173d44247b07efac038aae9301e2bf90c5b6ba
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213045348.Pke2iOrtWQhDFpaPpjtChE6gGvN3MhFELCehYxabU7o@z>

---
 .../os-specific/linux/minimal-bootstrap/bash/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index eb62b5df2a29..be07dba871da 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -124,6 +124,15 @@ bootBash.runCommand "${pname}-${version}"
       --disable-dependency-tracking \
       --without-bash-malloc
 
+    # builtins/psize.sh reads the pipe capacity from a file right after the
+    # pipeline that runs psize.aux.  Bash 2.05b returns from a pipeline when its
+    # last command exits, so the read can come before psize.aux has written, and
+    # the probe then falls back to 512.  Use the capacity of a Linux pipe with
+    # 4 KiB pages, 16 pages.  The empty psize.aux keeps make from running the
+    # probe, since pipesize.h is newer than it.
+    touch builtins/psize.aux
+    echo '#define PIPESIZE 65536' > builtins/pipesize.h
+
     # Build
     make -j $NIX_BUILD_CORES SHELL=bash
 

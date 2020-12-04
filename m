From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ssh-copy-id: init at 8.4p1
Date: Fri, 04 Dec 2020 17:35:29 +0000
Message-ID: <105896.patch.7b61164e5706@nixpkgs.nixlore.dev>
In-Reply-To: <105896@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896/commits/7b61164e5706bd67045d755e822f132d2c9f672c
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/copyid.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/tools/networking/openssh/copyid.nix

diff --git a/pkgs/tools/networking/openssh/copyid.nix b/pkgs/tools/networking/openssh/copyid.nix
new file mode 100644
index 000000000000..3b3a0ba07d5e
--- /dev/null
+++ b/pkgs/tools/networking/openssh/copyid.nix
@@ -0,0 +1,12 @@
+{ runCommandNoCC, installShellFiles, openssh }:
+
+runCommandNoCC "ssh-copy-id-${openssh.version}" {
+  nativeBuildInputs = [ installShellFiles ];
+  meta = openssh.meta // {
+    description = "A tool to copy SSH public keys to a remote machine";
+    priority = (openssh.meta.priority or 0) - 1;
+  };
+} ''
+  install -Dm 755 {${openssh},$out}/bin/ssh-copy-id
+  installManPage ${openssh}/share/man/man1/ssh-copy-id.1.gz
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b40b3f8877e..588b9130fd81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6919,6 +6919,8 @@ in
     withGssapiPatches = true;
   });
 
+  ssh-copy-id = callPackage ../tools/networking/openssh/copyid.nix { };
+
   opensp = callPackage ../tools/text/sgml/opensp { };
 
   opentracker = callPackage ../applications/networking/p2p/opentracker { };

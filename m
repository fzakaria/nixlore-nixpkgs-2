From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercurial: backport fix for compat with 6.1
Date: Wed, 02 Feb 2022 19:06:46 +0000
Message-ID: <157885.patch.6ec8abbb7f4a@nixpkgs.nixlore.dev>
In-Reply-To: <157885@nixpkgs.nixlore.dev>
References: <157885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157885/commits/6ec8abbb7f4abd43eff07cca910ff6e2622ba0b6
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported from mercurial 6.0.2 (commit hg#6d2ddea0721a).

See https://www.mercurial-scm.org/pipermail/mercurial-packaging/2022-February/000325.html
---
 pkgs/applications/version-management/mercurial/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index eea3e7afb774..5cd573c9063f 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -20,6 +20,13 @@ let
       sha256 = "sha256-O0P2iXetD6dap/HlyPCoO6k1YhqyOWEpq7SY5W0b4I4=";
     };
 
+    patches = [
+      (fetchpatch {
+        url = "https://www.mercurial-scm.org/repo/hg-stable/raw-rev/6d2ddea0721a";
+        sha256 = "sha256-yaD8iSCevpxKp6uCozA7vjMHvcV3al7yLJ79Qh1V+l0=";
+      })
+    ];
+
     format = "other";
 
     passthru = { inherit python; }; # pass it so that the same version can be used in hg2git

From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mercurial: add patch to fix slow test output check
Date: Mon, 14 Mar 2022 16:02:06 +0000
Message-ID: <164130.patch.3fba8f409949@nixpkgs.nixlore.dev>
In-Reply-To: <164130@nixpkgs.nixlore.dev>
References: <164130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164130/commits/3fba8f409949dc4a0cd987314ce2b609580a1b09
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream patch: https://phab.mercurial-scm.org/D12381.
---
 pkgs/applications/version-management/mercurial/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index 808974a5f0d4..02103964ef48 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -37,6 +37,12 @@ let
         url = "https://phab.mercurial-scm.org/D12374?id=32639&download=true";
         sha256 = "sha256-5+7FW1ghTqfUKjqzfiTDHZXilYVfhCi7rKfYOnHWoD0=";
       })
+
+      (fetchpatch {
+        name = "tests-fix-glob-pattern-for-dynamic-timer-alignment.patch";
+        url = "https://phab.mercurial-scm.org/D12381?id=32652&download=true";
+        sha256 = "sha256-TBJ1XmuWhwIqd7eH+tV8VHBwfW+GzDugsFKr4C+wT2o=";
+      })
     ];
 
     format = "other";

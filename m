From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mercurialFull: skip an unstable experimental test
Date: Sat, 08 Jan 2022 12:52:07 +0000
Message-ID: <153998.patch.416883461db4@nixpkgs.nixlore.dev>
In-Reply-To: <153998@nixpkgs.nixlore.dev>
References: <153998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153998/commits/416883461db4d3b8d451155dd6b6886da876f16e
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/mercurial/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index b59bf1ff17e1..cc00f68461be 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -77,6 +77,10 @@ let
       # tests enforcing "/usr/bin/env" shebangs, which are patched for nix
       test-run-tests.t
       test-check-shbang.t
+
+      # unstable experimental/unsupported features
+      # https://bz.mercurial-scm.org/show_bug.cgi?id=6633#c1
+      test-git-interop.t
       EOF
 
       # extended timeout necessary for tests to pass on the busy CI workers

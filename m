From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mercurial: extend tests timeout
Date: Thu, 18 Nov 2021 00:34:01 +0000
Message-ID: <146451.patch.8e39c0f750f9@nixpkgs.nixlore.dev>
In-Reply-To: <146451@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451/commits/8e39c0f750f91c6717f017355de9f381344e9286
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which otherwise often time out on our busy CI workers.
---
 pkgs/applications/version-management/mercurial/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index b0d7c26abdd6..8320491758ea 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -77,7 +77,8 @@ let
       test-check-shbang.t
       EOF
 
-      export HGTESTFLAGS="--blacklist blacklists/nix"
+      # extended timeout necessary for tests to pass on the busy CI workers
+      export HGTESTFLAGS="--blacklist blacklists/nix --timeout 600"
       make check
     '';
 

From: "yihuang" <yi.codeplayer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix "invalid Git revision 'master'"
Date: Sat, 03 Oct 2020 16:04:47 +0000
Message-ID: <99486.patch.2826d9f28aa2@nixpkgs.nixlore.dev>
In-Reply-To: <99486@nixpkgs.nixlore.dev>
References: <99486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99486/commits/2826d9f28aa2952c04080461f6aa600b297d7f6d
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- when working with git dependency
---
 pkgs/development/tools/poetry2nix/poetry2nix/bin/poetry2nix    | 2 +-
 pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/bin/poetry2nix b/pkgs/development/tools/poetry2nix/poetry2nix/bin/poetry2nix
index 355cebfd50c4..5627fafe9de7 100755
--- a/pkgs/development/tools/poetry2nix/poetry2nix/bin/poetry2nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/bin/poetry2nix
@@ -32,7 +32,7 @@ def fetch_git(pkg):
                 "--url",
                 pkg["source"]["url"],
                 "--rev",
-                pkg["source"]["reference"],
+                pkg["source"]["resolved_reference"],
             ],
             stdout=subprocess.PIPE,
             stderr=subprocess.PIPE,
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix b/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix
index 9619e3649379..f683379525e4 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/mk-poetry-dep.nix
@@ -157,7 +157,7 @@ pythonPackages.callPackage
           (
             builtins.fetchGit {
               inherit (source) url;
-              rev = source.reference;
+              rev = source.resolved_reference;
               ref = sourceSpec.branch or sourceSpec.rev or sourceSpec.tag or "HEAD";
             }
           ) else if isLocal then (poetryLib.cleanPythonSources { src = localDepPath; }) else

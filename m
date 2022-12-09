From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: mark insecure
Date: Fri, 09 Dec 2022 18:14:15 +0000
Message-ID: <205344.patch.3ce40861cb4e@nixpkgs.nixlore.dev>
In-Reply-To: <205344@nixpkgs.nixlore.dev>
References: <205344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205344/commits/3ce40861cb4ee79cb2289d2cf75afe12af11b4f4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of cleo in poetry.lock (1.0.0a5) is vulnerable to
CVE-2022-42966.

(cherry picked from commit d1bdaa9a99b32fb2e6884be00508ef989eacdf5c)
---
 .../tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
index 868599bde689..818814e87afe 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
@@ -50,5 +50,8 @@ poetry2nix.mkPoetryApplication {
   meta = with lib; {
     inherit (python.meta) platforms;
     maintainers = with maintainers; [ adisbladis jakewaksbaum ];
+    knownVulnerabilities = [
+      "CVE-2022-42966"  # cleo version in poetry.lock is vulnerable
+    ];
   };
 }

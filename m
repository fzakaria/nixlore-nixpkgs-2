From: "pennae" <82953136+pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows: fix manual-rendering.yml
Date: Sun, 11 Sep 2022 01:24:28 +0000
Message-ID: <190736.patch.6f843058847c@nixpkgs.nixlore.dev>
In-Reply-To: <190736@nixpkgs.nixlore.dev>
References: <190736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190736/commits/6f843058847cd05c11f183c38d7c1ea3f5737bbe
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the check command didn't set NIX_PATH, so compare-manuals.sh (which is a nix-shell script) failed.
---
 .github/workflows/manual-rendering.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/manual-rendering.yml b/.github/workflows/manual-rendering.yml
index 6c4a9507c5ca..4f5486f2acff 100644
--- a/.github/workflows/manual-rendering.yml
+++ b/.github/workflows/manual-rendering.yml
@@ -44,6 +44,7 @@ jobs:
       - name: Compare DocBook and MD manuals
         id: check
         run: |
+          export NIX_PATH=nixpkgs=$(pwd)
           .github/workflows/compare-manuals.sh \
             docbook/share/doc/nixos/options.html \
             md/share/doc/nixos/options.html

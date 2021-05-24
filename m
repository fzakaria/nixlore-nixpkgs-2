From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/nixos-manual.yml: add repository_owner condition
Date: Mon, 24 May 2021 22:39:09 +0000
Message-ID: <124310.patch.8cb51f8c7424@nixpkgs.nixlore.dev>
In-Reply-To: <124310@nixpkgs.nixlore.dev>
References: <124310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124310/commits/8cb51f8c7424aaa1293e68e3b58680df1b831ec2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have this set in the other actions, it prevents the action from
running in PRs made against forks.
---
 .github/workflows/nixos-manual.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/nixos-manual.yml b/.github/workflows/nixos-manual.yml
index 101cd3906bef..80ffc9c12be4 100644
--- a/.github/workflows/nixos-manual.yml
+++ b/.github/workflows/nixos-manual.yml
@@ -11,6 +11,7 @@ on:
 jobs:
   tests:
     runs-on: ubuntu-latest
+    if: github.repository_owner == 'NixOS'
     steps:
     - uses: actions/checkout@v2
     - uses: cachix/install-nix-action@v12

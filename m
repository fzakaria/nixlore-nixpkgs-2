From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/workflows/manual-{nixos,nixpkgs}.yml: add `repository_owner` condition
Date: Thu, 27 May 2021 00:16:26 +0000
Message-ID: <124559.patch.bed522c31671@nixpkgs.nixlore.dev>
In-Reply-To: <124559@nixpkgs.nixlore.dev>
References: <124559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124559/commits/bed522c31671d104708e1139705d04463596d456
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have this set in the other actions, it prevents the action from
running in PRs made against forks.
---
 .github/workflows/manual-nixos.yml   | 1 +
 .github/workflows/manual-nixpkgs.yml | 1 +
 2 files changed, 2 insertions(+)

diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
index c885f6f7665c..032a456569d3 100644
--- a/.github/workflows/manual-nixos.yml
+++ b/.github/workflows/manual-nixos.yml
@@ -12,6 +12,7 @@ on:
 jobs:
   nixos:
     runs-on: ubuntu-latest
+    if: github.repository_owner == 'NixOS'
     steps:
       - uses: actions/checkout@v2
         with:
diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
index 6f7ad10efd90..77655c494e06 100644
--- a/.github/workflows/manual-nixpkgs.yml
+++ b/.github/workflows/manual-nixpkgs.yml
@@ -12,6 +12,7 @@ on:
 jobs:
   nixpkgs:
     runs-on: ubuntu-latest
+    if: github.repository_owner == 'NixOS'
     steps:
       - uses: actions/checkout@v2
         with:

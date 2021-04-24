From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cache manual results only for pushes
Date: Sat, 24 Apr 2021 17:35:58 +0000
Message-ID: <120555.patch.a87ce69bcc25@nixpkgs.nixlore.dev>
In-Reply-To: <120555@nixpkgs.nixlore.dev>
References: <120555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120555/commits/a87ce69bcc25578ffcca2742abfa940d7c378567
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/manual-nixos.yml   | 10 +++-------
 .github/workflows/manual-nixpkgs.yml | 13 +++----------
 2 files changed, 6 insertions(+), 17 deletions(-)

diff --git a/.github/workflows/manual-nixos.yml b/.github/workflows/manual-nixos.yml
index c885f6f7665c..731ed35efcd7 100644
--- a/.github/workflows/manual-nixos.yml
+++ b/.github/workflows/manual-nixos.yml
@@ -1,9 +1,8 @@
 name: "Build NixOS manual"
 
-permissions: read-all
-
 on:
-  pull_request_target:
+  push:
+  pull_request:
     branches:
       - master
     paths:
@@ -13,10 +12,7 @@ jobs:
   nixos:
     runs-on: ubuntu-latest
     steps:
-      - uses: actions/checkout@v2
-        with:
-          # pull_request_target checks out the base branch by default
-          ref: refs/pull/${{ github.event.pull_request.number }}/merge
+      - uses: actions/checkout@v2.3.4
       - uses: cachix/install-nix-action@v13
         with:
           # explicitly enable sandbox
diff --git a/.github/workflows/manual-nixpkgs.yml b/.github/workflows/manual-nixpkgs.yml
index 6f7ad10efd90..7bae70b81a8e 100644
--- a/.github/workflows/manual-nixpkgs.yml
+++ b/.github/workflows/manual-nixpkgs.yml
@@ -1,9 +1,8 @@
 name: "Build Nixpkgs manual"
 
-permissions: read-all
-
 on:
-  pull_request_target:
+  push:
+  pull_request:
     branches:
       - master
     paths:
@@ -13,14 +12,8 @@ jobs:
   nixpkgs:
     runs-on: ubuntu-latest
     steps:
-      - uses: actions/checkout@v2
-        with:
-          # pull_request_target checks out the base branch by default
-          ref: refs/pull/${{ github.event.pull_request.number }}/merge
+      - uses: actions/checkout@v2.3.4
       - uses: cachix/install-nix-action@v13
-        with:
-          # explicitly enable sandbox
-          extra_nix_config: sandbox = true
       - uses: cachix/cachix-action@v9
         with:
           # This cache is for the nixos/nixpkgs manual builds and should not be trusted or used elsewhere.

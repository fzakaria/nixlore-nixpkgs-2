From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows: narrow pull_request event types
Date: Sun, 02 Aug 2020 03:59:20 +0000
Message-ID: <94511.patch.a6d3a55ec36e@nixpkgs.nixlore.dev>
In-Reply-To: <94511@nixpkgs.nixlore.dev>
References: <94511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94511/commits/a6d3a55ec36ed4c8360106d5cd950a7f47caa7bb
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub pull_request event is triggered in a broad types, which triggers
these workflows unnecessarily.
---
 .github/workflows/editorconfig.yml | 1 +
 .github/workflows/wait-ofborg.yml  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 70959b42aa16..53e41d198df3 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -2,6 +2,7 @@ name: actions
 
 on:
   pull_request:
+    types: [ opened, synchronize ]
     branches:
       - master
 
diff --git a/.github/workflows/wait-ofborg.yml b/.github/workflows/wait-ofborg.yml
index 35c58b2e9120..5b605eb75a0f 100644
--- a/.github/workflows/wait-ofborg.yml
+++ b/.github/workflows/wait-ofborg.yml
@@ -1,6 +1,7 @@
 name: "Wait for ofborg"
 on:
   pull_request:
+    types: [ opened, synchronize ]
 jobs:
   tests:
     runs-on: ubuntu-latest

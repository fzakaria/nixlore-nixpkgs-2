From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labeler: don't use path-based labeling for BSD
Date: Thu, 17 Mar 2022 14:58:44 +0000
Message-ID: <164604.patch.3f2d941692b4@nixpkgs.nixlore.dev>
In-Reply-To: <164604@nixpkgs.nixlore.dev>
References: <164604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164604/commits/3f2d941692b469d7f5723d674d3390f06265a402
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg labels the bsd and darwin platforms based on the title, which
conflicts with the labeler action's `sync-labels` setting (if no paths
are changed, it'll remove the label).
---
 .github/labeler.yml | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index c5c10d3e4bc1..a48f60e77638 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -5,10 +5,6 @@
   - pkgs/development/libraries/agda/**/*
   - pkgs/top-level/agda-packages.nix
 
-"6.topic: bsd":
-  - pkgs/os-specific/bsd/**/*
-  - pkgs/stdenv/freebsd/**/*
-
 "6.topic: cinnamon":
   - pkgs/desktops/cinnamon/**/*
 

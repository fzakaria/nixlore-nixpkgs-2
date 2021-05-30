From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labels: cacerts always needs backporting
Date: Sun, 30 May 2021 14:41:45 +0000
Message-ID: <124966.patch.96ce43b809a5@nixpkgs.nixlore.dev>
In-Reply-To: <124966@nixpkgs.nixlore.dev>
References: <124966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124966/commits/96ce43b809a5f66eef339051bba53e9c046d1cd2
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, we should always be backporting cacerts changes
to keep our stable version up to date with the latest trust
chains.

Not perfect: will mislabel changes on stable branches probably,
but I think that is a reasonable tradeoff.
---
 .github/labeler.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 5dd885552d62..2c15e7e18be4 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -152,3 +152,6 @@
 
 "8.has: module (update)":
   - nixos/modules/**/*
+  
+"9.needs: port to stable":
+  - pkgs/data/misc/cacert/default.nix

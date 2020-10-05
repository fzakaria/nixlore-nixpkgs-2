From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] top-level: ignore unexpected args
Date: Mon, 05 Oct 2020 20:33:02 +0000
Message-ID: <99659.patch.cac04b59c34e@nixpkgs.nixlore.dev>
In-Reply-To: <99659@nixpkgs.nixlore.dev>
References: <99659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99659/commits/cac04b59c34ede2fd3a8a156f41f367333889c3f
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes both `nix-shell` failing to eval with `nixUnstable`, as well
as ofborg's failure to eval on aarch64 due to passing an "unexpected
arg" (https://github.com/NixOS/ofborg/blob/1112e3a8c8621203fae71283d700e0383b5e1e80/ofborg/src/nix.rs#L334-L340).
---
 pkgs/top-level/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 904ef8d39796..dfa68ba31b84 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -38,6 +38,9 @@
   # environment. See below for the arguments given to that function, the type of
   # list it returns.
   stdenvStages ? import ../stdenv
+
+, # Ignore unexpected args.
+  ...
 } @ args:
 
 let # Rename the function arguments

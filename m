From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system-path: Drop default Perl package
Date: Wed, 13 Sep 2023 12:37:22 +0000
Message-ID: <254942.patch.c24a05b00ee9@nixpkgs.nixlore.dev>
In-Reply-To: <254942@nixpkgs.nixlore.dev>
References: <254942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254942/commits/c24a05b00ee9903b12504b80f0f084e5d6dffce6
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no real reason to include it here as pretty much every tool
that needs it will have it wrapped somehow.
---
 nixos/doc/manual/release-notes/rl-2311.section.md | 2 ++
 nixos/modules/config/system-path.nix              | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 044d7686ae5c..ef22cd09ab34 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -73,6 +73,8 @@
 
 - `writeTextFile` now requires `executable` to be boolean, values like `null` or `""` will now fail to evaluate.
 
+- The default system path does not contain `perl` anymore. Users who still need the package have to add it to `environment.systemPackages` explicitly.
+
 - The latest version of `clonehero` now stores custom content in `~/.clonehero`. See the [migration instructions](https://clonehero.net/2022/11/29/v23-to-v1-migration-instructions.html). Typically, these content files would exist along side the binary, but the previous build used a wrapper script that would store them in `~/.config/unity3d/srylain Inc_/Clone Hero`.
 
 - The `services.hostapd` module was rewritten to support `passwordFile` like options, WPA3-SAE, and management of multiple interfaces. This breaks compatibility with older configurations.
diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index e8bbeac4f720..a4d7885e2ae1 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -43,7 +43,6 @@ let
 
   defaultPackageNames =
     [ "nano"
-      "perl"
       "rsync"
       "strace"
     ];

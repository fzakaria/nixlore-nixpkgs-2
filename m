From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] flake.nix: Add modules.generic.nixpkgs
Date: Sun, 14 May 2023 22:11:19 +0000
Message-ID: <231940.patch.bfe8fd23c8db@nixpkgs.nixlore.dev>
In-Reply-To: <231940@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940/commits/bfe8fd23c8db4de5237c5289a0688329dfbab985
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A helper for module system applications.

Naming compatible with https://github.com/NixOS/nix/issues/6257
To be supported by nix flake check in https://github.com/NixOS/nix/pull/8332
Concept is in the spirit of a proposed module based solution to [RFC 0078 System-agnostic configuration file generators](https://github.com/NixOS/rfcs/pull/78).
---
 doc/using/configuration.chapter.md | 7 +++++++
 flake.nix                          | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 8d246b117b05..69f5f8f191cc 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -191,6 +191,13 @@ list-id: configuration-variable-list
 source: ../config-options.json
 ```
 
+## Calling Nixpkgs from the Module System {#sec-invoke-nixpkgs-by-module}
+
+For [module system](#module-system) application authors, Nixpkgs provides a reusable module for the purpose of invoking Nixpkgs. Most users should not have to be aware of this. The documentation for its options is meant to be re-exposed in the application's documentation and is therefore not repeated here.
+
+Applications can import the implementation file [`"${nixpkgs}/pkgs/top-level/module/module.nix"`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/module/module.nix).
+
+The flake attribute (experimental) for this module is `.modules.generic.nixpkgs`.
 
 ## Declarative Package Management {#sec-declarative-package-management}
 
diff --git a/flake.nix b/flake.nix
index fa00bffcdf92..715c0c0b8dd7 100644
--- a/flake.nix
+++ b/flake.nix
@@ -71,5 +71,12 @@
         */
         readOnlyPkgs = ./nixos/modules/misc/nixpkgs/read-only.nix;
       };
+
+      modules = {
+        /* Modules that are not specific to any application of the module system. */
+        generic = {
+          nixpkgs = ./pkgs/top-level/module/module.nix;
+        };
+      };
     };
 }

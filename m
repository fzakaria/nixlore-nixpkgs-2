From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgudev: fix build with libudev-zero
Date: Wed, 02 Aug 2023 00:47:29 +0000
Message-ID: <246677.patch.1e2afd11a1e5@nixpkgs.nixlore.dev>
In-Reply-To: <246677@nixpkgs.nixlore.dev>
References: <246677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246677/commits/1e2afd11a1e5f2abdc5ea6422b0f0a629f9dcaae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit a27a2a801479688084753ac329bdc9886f2ad3b0 enabled the tests
for libgudev, but those tests rely on a tool (umockdev) which only
works with one particular libudev provider.

Let's preserve the ability to use this package with other providers
such as libudev-zero by telling meson to disable the tests when
finalAttrs.doCheck has been overridden to `false`.
---
 pkgs/development/libraries/libgudev/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
index 5098bd9f65ca..83b0fa0b6de2 100644
--- a/pkgs/development/libraries/libgudev/default.nix
+++ b/pkgs/development/libraries/libgudev/default.nix
@@ -46,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
     umockdev
   ];
 
+  mesonFlags = [
+    # to build with non-udev libudev providers (e.g. libudev-zero), tests must be disabled
+    (lib.mesonEnable "tests" finalAttrs.doCheck)
+  ];
+
   doCheck = true;
   mesonFlags = lib.optional (!finalAttrs.finalPackage.doCheck) "-Dtests=disabled";
 

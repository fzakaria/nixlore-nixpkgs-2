From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSUserEnv: symlink /etc/nix
Date: Thu, 25 Feb 2021 19:36:05 +0000
Message-ID: <114400.patch.e41249e46685@nixpkgs.nixlore.dev>
In-Reply-To: <114400@nixpkgs.nixlore.dev>
References: <114400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114400/commits/e41249e46685ba0ac99539ef6130fb4a33186735
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes experimental-features option not being available in fhs
and breaking the flakes feature
---
 pkgs/build-support/build-fhs-userenv/env.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
index 89b567a249f6..226904f311b6 100644
--- a/pkgs/build-support/build-fhs-userenv/env.nix
+++ b/pkgs/build-support/build-fhs-userenv/env.nix
@@ -81,6 +81,9 @@ let
       # compatibility with NixOS
       ln -s /host/etc/static static
 
+      # symlink nix config
+      ln -s /host/etc/nix nix
+
       # symlink some NSS stuff
       ln -s /host/etc/passwd passwd
       ln -s /host/etc/group group

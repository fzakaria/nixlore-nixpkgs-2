From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust-hypervisor-firmware: add explanation
Date: Mon, 25 Sep 2023 21:42:18 +0000
Message-ID: <257345.patch.78f1398f6e75@nixpkgs.nixlore.dev>
In-Reply-To: <257345@nixpkgs.nixlore.dev>
References: <257345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257345/commits/78f1398f6e75f9954ac3facd7e8cafcd297cccf7
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yureka <yuka@yuka.dev>
---
 .../virtualization/rust-hypervisor-firmware/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
index 00afb22d2a76..ddb06a97f162 100644
--- a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
+++ b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
@@ -25,6 +25,9 @@ let
     };
   };
 
+  # inherit (cross) rustPlatform;
+  # ^ breaks because we are doing a no_std embedded build with a custom sysroot,
+  # but the fast_cross rustc wrapper already passes a sysroot argument
   rustPlatform = cross.makeRustPlatform {
     inherit rustc cargo;
   };

From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lkl: mark it broken on i686-linux
Date: Thu, 18 May 2023 20:03:20 +0000
Message-ID: <232702.patch.2197e0cbd6d7@nixpkgs.nixlore.dev>
In-Reply-To: <232702@nixpkgs.nixlore.dev>
References: <232702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232702/commits/2197e0cbd6d756a6fd691f4ef0a73a6af7c7f2ea
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No one maintains i686 seriously enough, we will mark it as broken until miracle occurs.
---
 nixos/doc/manual/release-notes/rl-2305.section.md | 2 ++
 pkgs/applications/virtualization/lkl/default.nix  | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index c5a29ed9f202..df73b9eb9902 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -341,6 +341,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `i686-linux` NixOS tests requiring a system image (i.e. boot-related, etc.) are broken until [LKL](https://lkl.github.io/) is fixed on i686-linux or someone introduces a slowpath in `make-disk-image` for creating images without `cptofs` (fully in VM for example) which would only depend on QEMU then.
+
 - `vim_configurable` has been renamed to `vim-full` to avoid confusion: `vim-full`'s build-time features are configurable, but both `vim` and `vim-full` are _customizable_ (in the sense of user configuration, like vimrc).
 
 - Pantheon now defaults to Mutter 43 and GNOME settings daemon 43, all Pantheon packages are now tracking elementary OS 7 updates.
diff --git a/pkgs/applications/virtualization/lkl/default.nix b/pkgs/applications/virtualization/lkl/default.nix
index f091aad6bf54..ead5b9c0fdab 100644
--- a/pkgs/applications/virtualization/lkl/default.nix
+++ b/pkgs/applications/virtualization/lkl/default.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
     homepage    = "https://github.com/lkl/linux/";
     platforms   = platforms.linux; # Darwin probably works too but I haven't tested it
     license     = licenses.gpl2;
+    broken      = stdenv.is686; # No one really maintain it on i686 and it blocks all NixOS tests.
     maintainers = with maintainers; [ copumpkin raitobezarius ];
   };
 }

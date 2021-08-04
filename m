From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: move makeWrapper to nativeBuildInputs
Date: Wed, 04 Aug 2021 17:12:38 +0000
Message-ID: <132685.patch.14b3a1577866@nixpkgs.nixlore.dev>
In-Reply-To: <132685@nixpkgs.nixlore.dev>
References: <132685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132685/commits/14b3a15778669c87ca9e87ec7f7ac65dc6dc90f9
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 4df14e030aea..d4ee107df24e 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -51,12 +51,12 @@ stdenv.mkDerivation rec {
     sha256 = "1f9hz8rf12jm8baa7kda34yl4hyl0xh0c4ap03krfjx23i3img47";
   };
 
-  nativeBuildInputs = [ python python.pkgs.sphinx pkg-config flex bison meson ninja ]
+  nativeBuildInputs = [ makeWrapper python python.pkgs.sphinx pkg-config flex bison meson ninja ]
     ++ optionals gtkSupport [ wrapGAppsHook ]
     ++ optionals stdenv.isLinux [ autoPatchelfHook ];
   buildInputs =
     [ zlib glib perl pixman
-      vde2 texinfo makeWrapper lzo snappy
+      vde2 texinfo lzo snappy
       gnutls nettle curl
     ]
     ++ optionals ncursesSupport [ ncurses ]

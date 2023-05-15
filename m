From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] release-notes: add missing headings
Date: Mon, 15 May 2023 08:06:33 +0000
Message-ID: <232000.patch.4f4ef618070e@nixpkgs.nixlore.dev>
In-Reply-To: <232000@nixpkgs.nixlore.dev>
References: <232000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232000/commits/4f4ef618070e4ff2655b0739b7b12ad4d1fd30b0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2305.section.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 2ed6e315ec6c..2807fd13f98d 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -524,14 +524,14 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 ## Detailed migration information {#sec-release-23.05-migration}
 
-### libgcc is now packaged separately, may affect downstream packages
+### libgcc is now packaged separately, may affect downstream packages {#sec-release-23.05-migration-libgcc}
 
 Nixpkgs now puts `libgcc` in its own package, as most distributions
 do.  If you maintain a Nix expression outside of nixpkgs you may
 encounter link failures mentioning `-lgcc_s`, especially if you are
 using `autoPatchelf`.
 
-#### What do the link failures look like?
+#### What do the link failures look like? {#sec-release-23.05-migration-libgcc-what}
 
 It depends on what compiler and linker you're using.  Here are a few
 examples:
@@ -546,7 +546,7 @@ searching for dependencies of /nix/store/svym0wxqk6qp7dc7dxq3c5apw83jqqm6-cargo-
     libgcc_s.so.1 -> not found!
 ```
 
-#### How can I fix the link failures?
+#### How can I fix the link failures? {#sec-release-23.05-migration-libgcc-how}
 
 If you experience link failures like the one above, please try the
 following:
@@ -560,7 +560,7 @@ following:
 3. Change any use of `autoPatchelfHook` to
    `autoPatchelfHookWithLibgcc`.
 
-#### Why was libgcc moved to its own package?
+#### Why was libgcc moved to its own package? {#sec-release-23.05-migration-libgcc-why}
 
 Previously, nixpkgs copied `libgcc_s.so` out of the package which
 builds it (`gcc`) and into an unrelated package (`glibc`).  This
@@ -574,7 +574,7 @@ artificial constraints on our bootstrap sequence.
 Complete technical details can be found in commit
 [7553d0fe29801938bcb280bb324b579ef9016aea](https://github.com/NixOS/nixpkgs/pull/209870/commits/7553d0fe29801938bcb280bb324b579ef9016aea).
 
-#### Why can't this be fixed automatically in nixpkgs?
+#### Why can't this be fixed automatically in nixpkgs? {#sec-release-23.05-migration-libgcc-why2}
 
 Glibc `dlopen()`s `libgcc_s` in order to implement [`pthread`
 cancellation](https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379542735), by unwinding the stack.  Glibc also implements the

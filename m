From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] musl: fix predicates
Date: Wed, 13 Oct 2021 03:39:02 +0000
Message-ID: <141448.patch.66c8fb2e5d17@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/66c8fb2e5d177dd9c077759b47d28a8ff12323f7
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/musl/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index 69da144a68e6..6bab5b78992c 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -149,7 +149,7 @@ stdenv.mkDerivation rec {
     license     = licenses.mit;
     # See https://wiki.musl-libc.org/supported-platforms.html
     platforms   = platforms.filterDoubles (
-      double: with systems.inspect;
+      double: with systems.inspect.predicates; (
         (isLinux double)
         && (
           (isx86 double)
@@ -159,8 +159,9 @@ stdenv.mkDerivation rec {
           || (isPower double)
           || (isOr1k double)
           || (isS390 double)
-          || ((isRiscV double) && (is64Bit double))
+          || ((isRiscV double) && (is64bit double))
         )
+      )
     );
     maintainers = with maintainers; [ thoughtpolice dtzWill ];
   };

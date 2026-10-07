From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luastatus: use Lua 5.5
Date: Wed, 07 Oct 2026 15:17:44 +0000
Message-ID: <571359.patch.813db981bdec@nixpkgs.nixlore.dev>
In-Reply-To: <571359@nixpkgs.nixlore.dev>
References: <571359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571359/commits/813db981bdecbcd59399cdf9800626930f7ab1fe
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 instead of the generic Lua 5.2 compatibility input.
luastatus 0.6.0's CMake build finds the selected interpreter through
the generic `lua` pkg-config name; upstream master only adds the
versioned Lua 5.5 names to that search list.

https://github.com/shdown/luastatus/commit/6805f409fe07d36c922c49983e59d5bd1a5fa355

User widget scripts now run with Lua 5.5 semantics instead of 5.2.
Plugins that push values with lua_pushnumber, such as the alsa plugin's
volume fields, now deliver floats, so concatenating them prints 65536.0
rather than 65536. Lua 5.1 compatibility functions that the previous 5.2
compatibility build provided, such as unpack and loadstring, are no
longer available.

Built on x86_64-linux and the binary links liblua.so.5.5. All seven
shipped Lua plugins pass luac -p with Lua 5.5. A timer widget and the
shipped mem-usage-linux plugin ran through the stdout barlib and
reported Lua 5.5 with integer values.

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Codex (GPT-6.1-Sol)
---
 pkgs/by-name/lu/luastatus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
index 3eee0074b3b8..e6d689abd47c 100644
--- a/pkgs/by-name/lu/luastatus/package.nix
+++ b/pkgs/by-name/lu/luastatus/package.nix
@@ -19,7 +19,7 @@
   util-linux,
   libselinux,
   libsepol,
-  lua5_2_compat,
+  lua5_5,
   docutils,
   libxcb,
   libx11,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     pcre2
     util-linux
-    lua5_2_compat
+    lua5_5
     docutils
   ];
 

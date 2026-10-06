From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: use lua5_5 for non-LuaJIT builds
Date: Tue, 06 Oct 2026 18:51:12 +0000
Message-ID: <570975.patch.8083b7b7ce2d@nixpkgs.nixlore.dev>
In-Reply-To: <570975@nixpkgs.nixlore.dev>
References: <570975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570975/commits/8083b7b7ce2dae976025bc230951c09bbce6c39d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The withLuaJIT = false variant linked lua5_2_compat. rspamd 4.3.1 has
explicit Lua 5.5 code paths for the allocator and GC parameters:
https://github.com/rspamd/rspamd/blob/73b8fe1d6b1d154b0fe1d8d90d217b8f036e44a5/src/lua/lua_common.c#L1018
https://github.com/rspamd/rspamd/blob/73b8fe1d6b1d154b0fe1d8d90d217b8f036e44a5/src/lua/lua_common.c#L1182

Its CMake Lua search also has a lua5.5 entry, but the first, generic
liblua and lua.h search already finds lua5_5 when that is the only Lua in
buildInputs:
https://github.com/rspamd/rspamd/blob/73b8fe1d6b1d154b0fe1d8d90d217b8f036e44a5/CMakeLists.txt#L175-L211

The default build (withLuaJIT = true) is unchanged.

Overrides that supply a custom interpreter now pass it as lua5_5 instead
of lua5_2_compat.

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude (Opus 5.5)
Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/rs/rspamd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 9650d71ffe4c..f3991d45e31c 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -18,7 +18,7 @@
   lapack,
   libarchive,
   libsodium,
-  lua5_2_compat,
+  lua5_5,
   luajit,
   openssl,
   pcre2,
@@ -36,7 +36,7 @@
 }:
 
 let
-  lua = lua5_2_compat;
+  lua = lua5_5;
   inherit (lib)
     cmakeFeature
     ;

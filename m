From: "Andrew Morgan" <1342360+anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nextcord: fix issue with loading libopus
Date: Thu, 14 Jul 2022 23:40:26 +0000
Message-ID: <181539.patch.1a3c75d8f126@nixpkgs.nixlore.dev>
In-Reply-To: <181539@nixpkgs.nixlore.dev>
References: <181539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181539/commits/1a3c75d8f12667bd2ab72bd3e4ee2f6b311f1684
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The substitution patch used to point nextcord to the installed location
of libopus in nix's store was incorrectly formatted:

* `@opus@` was used while default.nix attempted to substitute instances of
  `@libopus@`.
* `ctypes.util.find_library(<library_name>)` will return a path to a
  library. If we already have the path (provided by the substitution),
  then `find_library` is not necessary to call (nor will it produce the
  desired result).
---
 pkgs/development/python-modules/nextcord/paths.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nextcord/paths.patch b/pkgs/development/python-modules/nextcord/paths.patch
index 8e6b58897f55..b5c9ce4f77a7 100644
--- a/pkgs/development/python-modules/nextcord/paths.patch
+++ b/pkgs/development/python-modules/nextcord/paths.patch
@@ -7,7 +7,7 @@ index 52e4ddbd..d8b8090b 100644
              _lib = libopus_loader(_filename)
          else:
 -            opus = ctypes.util.find_library("opus")
-+            opus = ctypes.util.find_library("@opus@")
++            opus = "@libopus@"
  
              if opus is None:
                  _lib = None

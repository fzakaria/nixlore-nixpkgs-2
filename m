From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geomyadae: fix build on darwin
Date: Tue, 04 Jul 2023 08:18:07 +0000
Message-ID: <241438.patch.05fd8d01ed8d@nixpkgs.nixlore.dev>
In-Reply-To: <241438@nixpkgs.nixlore.dev>
References: <241438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241438/commits/05fd8d01ed8d06afe4957cd661496eb5141f63a0
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A previous patch is no longer needed in the newest version.
---
 .../networking/gopher/geomyidae/default.nix         |  2 --
 .../gopher/geomyidae/modification-time.patch        | 13 -------------
 2 files changed, 15 deletions(-)
 delete mode 100644 pkgs/applications/networking/gopher/geomyidae/modification-time.patch

diff --git a/pkgs/applications/networking/gopher/geomyidae/default.nix b/pkgs/applications/networking/gopher/geomyidae/default.nix
index 61a33593a133..bd57b968140b 100644
--- a/pkgs/applications/networking/gopher/geomyidae/default.nix
+++ b/pkgs/applications/networking/gopher/geomyidae/default.nix
@@ -12,8 +12,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libressl ];
 
-  patches = lib.optionals stdenv.isDarwin [ ./modification-time.patch ];
-
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   meta = with lib; {
diff --git a/pkgs/applications/networking/gopher/geomyidae/modification-time.patch b/pkgs/applications/networking/gopher/geomyidae/modification-time.patch
deleted file mode 100644
index 145d2239b3e9..000000000000
--- a/pkgs/applications/networking/gopher/geomyidae/modification-time.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/geomyidae-v0.51/handlr.c b/geomyidae-v0.51/handlr.c
-index 0c230d32519..9fc043fa3c9 100644
---- a/handlr.c
-+++ b/handlr.c
-@@ -71,7 +71,7 @@ handledir(int sock, char *path, char *port, char *base, char *args,
- 					*type->type,
- 					dirent[i]->d_name,
- 					humansize(st.st_size),
--					humantime(&(st.st_mtim.tv_sec)),
-+					humantime(&(st.st_mtimespec.tv_sec)),
- 					e, ohost, port);
- 			free(file);
- 			free(dirent[i]);

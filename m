From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sacc: fix build on darwin
Date: Tue, 04 May 2021 12:44:07 +0000
Message-ID: <121691.patch.2cea48e5c6e1@nixpkgs.nixlore.dev>
In-Reply-To: <121691@nixpkgs.nixlore.dev>
References: <121691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121691/commits/2cea48e5c6e18a5a148fed11ae2f94ea5c3c35eb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SIGWINCH is not defined unless we pass -D_DARWIN_C_SOURCE, it seems.
---
 pkgs/applications/networking/gopher/sacc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/gopher/sacc/default.nix b/pkgs/applications/networking/gopher/sacc/default.nix
index 046ae42ebcb7..4d18f6a4f4a7 100644
--- a/pkgs/applications/networking/gopher/sacc/default.nix
+++ b/pkgs/applications/networking/gopher/sacc/default.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses ];
 
+  CFLAGS = lib.optionals stdenv.isDarwin [
+    "-D_DARWIN_C_SOURCE"
+  ];
+
   postPatch = ''
     substituteInPlace config.mk \
       --replace curses ncurses \

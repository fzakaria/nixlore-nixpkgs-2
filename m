From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Switch to lib.optional for parameter string
Date: Sun, 31 Oct 2021 16:49:04 +0000
Message-ID: <144010.patch.0b464d8e5c62@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010/commits/0b464d8e5c6284213263d98ca256bece0e133c41
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/nfd/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index b10e2e103801..5665a9dc8e62 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -33,8 +33,7 @@ stdenv.mkDerivation rec {
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
     "--with-tests"
-    (lib.optionalString (!withWebSocket) "--without-websocket")
-  ];
+  ] ++ lib.optional (!withWebSocket) "--without-websocket";
 
   doCheck = true;
   checkPhase = ''

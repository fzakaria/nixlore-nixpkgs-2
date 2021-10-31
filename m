From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Default to fetch NFD submodules
Date: Sun, 31 Oct 2021 16:49:02 +0000
Message-ID: <144010.patch.c2f444376023@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010/commits/c2f444376023159f7cb9a4325a3ba33b1689e8aa
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nfd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index e3f7c84b82db..567b407b8117 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     repo = lib.toUpper pname;
     rev = "NFD-${version}";
     sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
-    fetchSubmodules = withWebSocket;
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ pkg-config sphinx wafHook ];
@@ -33,7 +33,8 @@ stdenv.mkDerivation rec {
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
     "--with-tests"
-  ] ++ lib.optional (!withWebSocket) "--without-websocket";
+    (lib.optionalString (!withWebSocket) "--without-websocket")
+  ];
 
   doCheck = true;
   checkPhase = ''

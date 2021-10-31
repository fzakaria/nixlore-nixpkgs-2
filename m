From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Add fetch submodules
Date: Sun, 31 Oct 2021 16:49:00 +0000
Message-ID: <144010.patch.339d20a2e476@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010/commits/339d20a2e47615f1d39c3d2414883fd85c661805
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NFD build script requires the complete websocket++ source in the build directory.
I could not build it reusing the packages websocket++.
---
 pkgs/servers/nfd/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index 5a9d0189a411..96d7e35af01f 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -23,15 +23,11 @@ stdenv.mkDerivation rec {
     repo = lib.toUpper pname;
     rev = "NFD-${version}";
     sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
+    fetchSubmodules = withWebSocket;
   };
 
   nativeBuildInputs = [ pkg-config sphinx wafHook ];
-  buildInputs = [ libpcap ndn-cxx openssl ] ++ lib.optional withSystemd systemd;
-
-  preConfigurePhase =
-    if withWebSocket then ''
-      ln -s ${websocketpp} websocketpp
-    '' else "";
+  buildInputs = [ libpcap ndn-cxx openssl websocketpp ] ++ lib.optional withSystemd systemd;
 
   wafConfigureFlags = [
     "--boost-includes=${boost.dev}/include"

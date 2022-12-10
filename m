From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nsjail: update homepage for v3.3
Date: Sat, 10 Dec 2022 17:14:20 +0000
Message-ID: <205507.patch.778d9e5d2608@nixpkgs.nixlore.dev>
In-Reply-To: <205507@nixpkgs.nixlore.dev>
References: <205507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205507/commits/778d9e5d2608cf54750f9de679b8d4f2763d28b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nsjail/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/nsjail/default.nix b/pkgs/tools/security/nsjail/default.nix
index 85d18edbf470..b2e17cae6b68 100644
--- a/pkgs/tools/security/nsjail/default.nix
+++ b/pkgs/tools/security/nsjail/default.nix
@@ -11,10 +11,10 @@ stdenv.mkDerivation rec {
     repo            = "nsjail";
     rev             = version;
     fetchSubmodules = true;
-    sha256          = "sha256-L5x3rUDd1nXxDjoP/ZErQa02w2MJSkMBlgu00cy1D3M=";
+    hash            = "sha256-L5x3rUDd1nXxDjoP/ZErQa02w2MJSkMBlgu00cy1D3M=";
   };
 
-  nativeBuildInputs = [ autoconf bison flex libtool pkg-config which installShellFiles ];
+  nativeBuildInputs = [ autoconf bison flex installShellFiles libtool pkg-config which ];
   buildInputs = [ libnl protobuf protobufc ];
   enableParallelBuilding = true;
 
@@ -23,13 +23,15 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstallPhase
     install -Dm755 nsjail "$out/bin/nsjail"
     installManPage nsjail.1
+    runHook postInstallPhase
   '';
 
   meta = with lib; {
     description = "A light-weight process isolation tool, making use of Linux namespaces and seccomp-bpf syscall filters";
-    homepage    = "http://nsjail.com/";
+    homepage    = "https://nsjail.dev/";
     license     = licenses.asl20;
     maintainers = with maintainers; [ arturcygan bosu c0bw3b ];
     platforms   = platforms.linux;

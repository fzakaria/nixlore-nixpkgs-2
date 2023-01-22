From: "Kai Lemke" <kai.lemke91@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Broken: pkgs.dgraph: 22.0.1 -> 22.0.2
Date: Sun, 22 Jan 2023 16:10:24 +0000
Message-ID: <212130.patch.0fa60ab06457@nixpkgs.nixlore.dev>
In-Reply-To: <212130@nixpkgs.nixlore.dev>
References: <212130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212130/commits/0fa60ab06457b09bf23a3d3aca0633cb9b645958
X-GitHub-Login: KaiLemke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/65ah74r0hqzajr6cp0z9wswap4xcykn5-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./dgraph
vendor/golang.org/x/sys/unix/syscall.go:83:16: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
vendor/golang.org/x/sys/unix/syscall_linux.go:2255:9: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
vendor/golang.org/x/sys/unix/syscall_unix.go:118:7: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
---
 pkgs/servers/dgraph/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/dgraph/default.nix b/pkgs/servers/dgraph/default.nix
index a324f64abfb4..76af34e77593 100644
--- a/pkgs/servers/dgraph/default.nix
+++ b/pkgs/servers/dgraph/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "dgraph";
-  version = "22.0.1";
+  version = "22.0.2";
 
   src = fetchFromGitHub {
     owner = "dgraph-io";
     repo = "dgraph";
     rev = "v${version}";
-    sha256 = "sha256-c4gNkT1N1yPotDhRjZvuVvO5TTaL2bqR5I+Z2PcvW10=";
+    sha256 = "sha256-jp9dBEGjwHZcb6S9vdM8FuLWUDSJ9TTS39CCNZY4EoY=";
   };
 
-  vendorSha256 = "sha256-K2Q2QBP6fJ3E2LEmZO2U/0DiQifrJVG0lcs4pO5yqrY=";
+  vendorSha256 = "sha256-czmLr8GqRoSXLfGf5o/cGCK7WTlZlRFsd4pMGF14XI0=";
 
   doCheck = false;
 

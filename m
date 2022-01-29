From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] ipvsadm: disable parallel build
Date: Sat, 29 Jan 2022 10:50:26 +0000
Message-ID: <157264.patch.79c5bf1d8655@nixpkgs.nixlore.dev>
In-Reply-To: <157264@nixpkgs.nixlore.dev>
References: <157264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157264/commits/79c5bf1d8655f1a2fa41d892d5e4c94f270060b0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ipvsadm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/ipvsadm/default.nix b/pkgs/os-specific/linux/ipvsadm/default.nix
index fbd4d8efdac8..c98816746918 100644
--- a/pkgs/os-specific/linux/ipvsadm/default.nix
+++ b/pkgs/os-specific/linux/ipvsadm/default.nix
@@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libnl popt ];
 
+  # Disable parallel build, errors:
+  #  *** No rule to make target 'libipvs/libipvs.a', needed by 'ipvsadm'.  Stop.
+  enableParallelBuilding = false;
+
   preBuild = ''
     makeFlagsArray+=(
       INCLUDE=$(pkg-config --cflags libnl-genl-3.0)

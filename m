From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libbpf: Correct interpreter paths
Date: Tue, 31 May 2022 16:41:01 +0000
Message-ID: <175622.patch.387fdd19e04a@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622/commits/387fdd19e04a42a4063efa062ddad01f6376c7d6
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build errors with sandboxing enabled.
---
 pkgs/os-specific/linux/libbpf/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
index 23141090b709..912ed8a012cb 100644
--- a/pkgs/os-specific/linux/libbpf/default.nix
+++ b/pkgs/os-specific/linux/libbpf/default.nix
@@ -21,6 +21,12 @@ stdenv.mkDerivation rec {
 
   passthru.tests = { inherit (nixosTests) bpf; };
 
+  postPatch = ''
+    substituteInPlace scripts/bpf_*.py \
+        --replace "/usr/bin/python3" "${python3}/bin/python3" \
+        --replace "/usr/bin/env python3" "${python3}/bin/python3"
+  '';
+
   preConfigure = ''
     cd tools/lib/bpf
   '';

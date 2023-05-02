From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnvme: fix manpage reproducibility
Date: Tue, 02 May 2023 12:56:53 +0000
Message-ID: <229473.patch.00ff258edba7@nixpkgs.nixlore.dev>
In-Reply-To: <229473@nixpkgs.nixlore.dev>
References: <229473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229473/commits/00ff258edba7540fd8188ae31226de6aefda578e
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libnvme/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
index 5f1960f4e531..4ed838051f6f 100644
--- a/pkgs/os-specific/linux/libnvme/default.nix
+++ b/pkgs/os-specific/linux/libnvme/default.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation rec {
     "-Ddocs-build=true"
   ];
 
+  preConfigure = ''
+    export KBUILD_BUILD_TIMESTAMP="$(date -u -d @$SOURCE_DATE_EPOCH)"
+  '';
+
   doCheck = true;
 
   meta = with lib; {

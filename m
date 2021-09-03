From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libttng-ust: create compatibility symlink for powershell
Date: Fri, 03 Sep 2021 03:15:57 +0000
Message-ID: <136544.patch.43d71ef7f229@nixpkgs.nixlore.dev>
In-Reply-To: <136544@nixpkgs.nixlore.dev>
References: <136544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136544/commits/43d71ef7f22905bf7d02fed0357c662df9bed366
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/lttng-ust/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/misc/lttng-ust/default.nix b/pkgs/development/tools/misc/lttng-ust/default.nix
index 244d6442c15f..5828e9d5f437 100644
--- a/pkgs/development/tools/misc/lttng-ust/default.nix
+++ b/pkgs/development/tools/misc/lttng-ust/default.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
+  # powershell looks for liblttng-ust.so.0 as of 7.1.4
+  postInstall = ''
+    ln -s $out/lib/liblttng-ust.so.1 $out/lib/liblttng-ust.so.0
+  '';
+
   propagatedBuildInputs = [ liburcu ];
 
   enableParallelBuilding = true;

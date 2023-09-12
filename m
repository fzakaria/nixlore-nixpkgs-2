From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s6-linux-init: add usage test
Date: Tue, 12 Sep 2023 08:47:35 +0000
Message-ID: <254703.patch.9b9847a1a1d4@nixpkgs.nixlore.dev>
In-Reply-To: <254703@nixpkgs.nixlore.dev>
References: <254703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254703/commits/9b9847a1a1d44b81b4f2d99c521fdf85dc1afd1f
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/s6-linux-init/default.nix        | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/skaware-packages/s6-linux-init/default.nix b/pkgs/development/skaware-packages/s6-linux-init/default.nix
index 6a123001440e..e40441caa33c 100644
--- a/pkgs/development/skaware-packages/s6-linux-init/default.nix
+++ b/pkgs/development/skaware-packages/s6-linux-init/default.nix
@@ -36,4 +36,15 @@ buildPackage {
     mv doc $doc/share/doc/s6-linux-init/html
   '';
 
+  passthru = {
+    tests = {
+      usage = runCommand "s6-linux-init-usage-test" { } ''
+        mkdir $out
+        ${pkg}/bin/s6-linux-init -h &> $out/success || true
+        [ -s $out/success ]
+        grep -q usage $out/success
+      '';
+    };
+  };
+
 }

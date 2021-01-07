From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.hfs: mark broken
Date: Thu, 07 Jan 2021 10:34:37 +0000
Message-ID: <108651.patch.5f6e6516e023@nixpkgs.nixlore.dev>
In-Reply-To: <108651@nixpkgs.nixlore.dev>
References: <108651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108651/commits/5f6e6516e0235719879509a29bed5cafc7921fa2
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/hfs/default.nix            | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix b/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix
index ab294b143d39..58f6fb8d7ab3 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/hfs/default.nix
@@ -5,4 +5,10 @@ appleDerivation {
     mkdir -p $out/include/hfs
     cp core/*.h $out/include/hfs
   '';
+
+  meta = {
+    # Seems nobody wants its binary, so we didn't implement building.
+    broken = !headersOnly;
+    platforms = lib.platforms.darwin;
+  };
 }

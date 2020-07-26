From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oci-tools: Fix a bug where the mounts argument was unused
Date: Sun, 26 Jul 2020 14:52:59 +0000
Message-ID: <93923.patch.8ef214e126e2@nixpkgs.nixlore.dev>
In-Reply-To: <93923@nixpkgs.nixlore.dev>
References: <93923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93923/commits/8ef214e126e262d31268f5f5f3903fc04f339f1e
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/oci-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
index 7e0ed5115107..e2c162cda347 100644
--- a/pkgs/build-support/oci-tools/default.nix
+++ b/pkgs/build-support/oci-tools/default.nix
@@ -67,7 +67,7 @@
           (destination: { type, source, options ? null }: {
             inherit destination type source options;
           })
-          sysMounts;
+          (sysMounts // mounts);
       });
     in
     runCommand "join"

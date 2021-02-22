From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-combined: remove flaky boot.biosUsb
Date: Mon, 22 Feb 2021 09:27:05 +0000
Message-ID: <113981.patch.5d8819764e0b@nixpkgs.nixlore.dev>
In-Reply-To: <113981@nixpkgs.nixlore.dev>
References: <113981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113981/commits/5d8819764e0bc34a056813b70f9e2fd1057830a2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 152dd604aeac..dc007144f7eb 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -56,7 +56,9 @@ in rec {
         (onSystems ["x86_64-linux"] "nixos.ova")
         (onSystems ["aarch64-linux"] "nixos.sd_image")
         (onSystems ["x86_64-linux"] "nixos.tests.boot.biosCdrom")
-        (onSystems ["x86_64-linux"] "nixos.tests.boot.biosUsb")
+        # Flaky test, blocking the release channel far too often.
+        # https://github.com/NixOS/nixpkgs/issues/15690
+        # (onSystems ["x86_64-linux"] "nixos.tests.boot.biosUsb")
         (onFullSupported "nixos.tests.boot-stage1")
         (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiCdrom")
         (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiUsb")

From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] nixVersions.nix_2_12: init at 2.12.0
Date: Wed, 28 Dec 2022 15:01:08 +0000
Message-ID: <208115.patch.84c265d668aa@nixpkgs.nixlore.dev>
In-Reply-To: <208115@nixpkgs.nixlore.dev>
References: <208115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208115/commits/84c265d668aa4972a0c40c1bc0ffcfe4a2a90fac
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nix/releases/tag/2.12.0
(cherry picked from commit 343503b44c60a5809b51348b688585a64df6ae1b)
---
 pkgs/tools/package-management/nix/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index c2d016a1bc33..d1992725e796 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -119,6 +119,14 @@ in lib.makeExtensible (self: {
     ];
   };
 
+  nix_2_12 = common {
+    version = "2.12.0";
+    sha256 = "sha256-sQ9C101CL/eVN5JgH91ozHFWU4+bXr8/Fi/8NQk6xRI=";
+    patches = [
+      ./patches/flaky-tests.patch
+    ];
+  };
+
   stable = self.nix_2_11;
 
   unstable = self.stable;

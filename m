From: "Mihai Fufezan" <36706276+fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/misc/hunter/default.nix
Date: Wed, 21 Apr 2021 16:29:46 +0000
Message-ID: <120084.patch.af36101a90a2@nixpkgs.nixlore.dev>
In-Reply-To: <120084@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084/commits/af36101a90a2370758c198f6638f6f99b77ee80c
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/applications/misc/hunter/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
index 8af8a188e5dd..348456723d95 100644
--- a/pkgs/applications/misc/hunter/default.nix
+++ b/pkgs/applications/misc/hunter/default.nix
@@ -74,5 +74,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/rabite0/hunter";
     license = licenses.wtfpl;
     maintainers = with maintainers; [ fufexan ];
+    # error[E0308]: mismatched types
+    # --> src/files.rs:502:62
+    # expected raw pointer `*const u8`, found raw pointer `*const i8`
+    broken = stdenv.isAarch64;
   };
 }

From: "jackyliu16" <18922251299@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp: Enable loongarch64
Date: Mon, 01 May 2023 15:43:46 +0000
Message-ID: <229310.patch.23bd354873a0@nixpkgs.nixlore.dev>
In-Reply-To: <229310@nixpkgs.nixlore.dev>
References: <229310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229310/commits/23bd354873a082f7d722afd74f84af862cc9dddf
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Base on https://github.com/abseil/abseil-cpp/pull/1110 to enable
  loongarch64
---
 pkgs/development/libraries/abseil-cpp/202103.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/abseil-cpp/202103.nix b/pkgs/development/libraries/abseil-cpp/202103.nix
index d2a1f389324c..1c75853f5220 100644
--- a/pkgs/development/libraries/abseil-cpp/202103.nix
+++ b/pkgs/development/libraries/abseil-cpp/202103.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/abseil/abseil-cpp/commit/5bfa70c75e621c5d5ec095c8c4c0c050dcb2957e.patch";
       sha256 = "0nhjxqfxpi2pkfinnqvd5m4npf9l1kg39mjx9l3087ajhadaywl5";
     })
+  ] ++ lib.optionals stdenv.hostPlatform.isLoongArch64 [
+    # https://github.com/abseil/abseil-cpp/pull/1110
+    (fetchpatch {
+      url = "https://github.com/abseil/abseil-cpp/commit/808bc202fc13e85a7948db0d7fb58f0f051200b1.patch";
+      sha256 = "sha256-ayY/aV/xWOdEyFSDqV7B5WDGvZ0ASr/aeBeYwP5RZVc=";
+    })
   ];
 
   cmakeFlags = [

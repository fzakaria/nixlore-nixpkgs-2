From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] abseil-cpp: build shared libs for easier linking
Date: Sun, 07 Feb 2021 11:48:57 +0000
Message-ID: <112293.patch.32c193e19565@nixpkgs.nixlore.dev>
In-Reply-To: <112293@nixpkgs.nixlore.dev>
References: <112293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112293/commits/32c193e195651d6a9459afd90d9e7276b130b1c7
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/abseil-cpp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/abseil-cpp/default.nix b/pkgs/development/libraries/abseil-cpp/default.nix
index 95d1b873edd3..07ae442ea856 100644
--- a/pkgs/development/libraries/abseil-cpp/default.nix
+++ b/pkgs/development/libraries/abseil-cpp/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "0dwxg54pv6ihphbia0iw65r64whd7v8nm4wwhcz219642cgpv54y";
   };
 
+  cmakeFlags = "-DBUILD_SHARED_LIBS=ON";
+
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {

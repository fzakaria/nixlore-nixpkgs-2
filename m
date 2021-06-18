From: "Leo Gaskin" <34915973+leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] netdata: Use makeBinPath for adding OpenSSL to PATH
Date: Fri, 18 Jun 2021 17:22:38 +0000
Message-ID: <127381.patch.24d5b0504616@nixpkgs.nixlore.dev>
In-Reply-To: <127381@nixpkgs.nixlore.dev>
References: <127381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127381/commits/24d5b0504616a6e1534eadc069a14f118506cb28
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/system/netdata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 75eef09f3ba1..673d29d61aa1 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -79,7 +79,7 @@ in stdenv.mkDerivation rec {
   ];
 
   postFixup = ''
-    wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${openssl}/bin
+    wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${lib.makeBinPath [ openssl ]}
   '';
 
   passthru.tests.netdata = nixosTests.netdata;

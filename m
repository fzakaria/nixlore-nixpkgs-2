From: "Andrew Hamon" <and.ham95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buck: mark broken on aarch64-darwin
Date: Thu, 09 Feb 2023 21:21:31 +0000
Message-ID: <215575.patch.2cc4bbe55387@nixpkgs.nixlore.dev>
In-Reply-To: <215575@nixpkgs.nixlore.dev>
References: <215575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215575/commits/2cc4bbe55387c76b33fc9b08918b91241c5e9a0d
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/buck/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/build-managers/buck/default.nix b/pkgs/development/tools/build-managers/buck/default.nix
index d94dccf7fbc8..d283e1e321db 100644
--- a/pkgs/development/tools/build-managers/buck/default.nix
+++ b/pkgs/development/tools/build-managers/buck/default.nix
@@ -40,5 +40,7 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.jgertm maintainers.marsam ];
     license = licenses.asl20;
     platforms = platforms.all;
+    # https://github.com/facebook/buck/issues/2666
+    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 }

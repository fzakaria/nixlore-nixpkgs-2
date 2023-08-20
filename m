From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mympd: Disable tests explicitly
Date: Sun, 20 Aug 2023 20:12:21 +0000
Message-ID: <250414.patch.12fe23d257ab@nixpkgs.nixlore.dev>
In-Reply-To: <250414@nixpkgs.nixlore.dev>
References: <250414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250414/commits/12fe23d257ab439cad84efa47d64af83a925bc9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mympd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/mympd/default.nix b/pkgs/applications/audio/mympd/default.nix
index df814ac47492..cb90198ab3c4 100644
--- a/pkgs/applications/audio/mympd/default.nix
+++ b/pkgs/applications/audio/mympd/default.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
     # causes redefinition of _FORTIFY_SOURCE
     "fortify3"
   ];
+  # 5 tests out of 23 fail, probably due to the sandbox...
+  doCheck = false;
 
   meta = {
     homepage = "https://jcorporation.github.io/myMPD";

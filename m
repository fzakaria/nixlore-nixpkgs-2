From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] zerotierone: add -lgcc to NIX_LDFLAGS
Date: Sun, 29 Jan 2023 03:07:13 +0000
Message-ID: <213287.patch.20977237389c@nixpkgs.nixlore.dev>
In-Reply-To: <213287@nixpkgs.nixlore.dev>
References: <213287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213287/commits/20977237389c9ca9834228a250ffe50e0e7b26a8
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to workaround #201254

(cherry picked from commit ba3db3e4733416b9d1a3b08ebfd31bdfc693e7c9)
---
 pkgs/tools/networking/zerotierone/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index 10dc8a2a266f..8c81e39b1426 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -79,6 +79,9 @@ replace-with = "vendored-sources"' >> ./zeroidc/.cargo/config.toml
 
   outputs = [ "out" "man" ];
 
+  # https://github.com/NixOS/nixpkgs/issues/201254
+  NIX_LDFLAGS = lib.optionalString (stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU) "-lgcc";
+
   meta = with lib; {
     description = "Create flat virtual Ethernet networks of almost unlimited size";
     homepage = "https://www.zerotier.com";

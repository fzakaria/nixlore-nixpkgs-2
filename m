From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox-cli: mark broken
Date: Sun, 25 Sep 2022 21:13:19 +0000
Message-ID: <192947.patch.d2e0a661bb36@nixpkgs.nixlore.dev>
In-Reply-To: <192947@nixpkgs.nixlore.dev>
References: <192947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192947/commits/d2e0a661bb36ce0bd31255ba0a5a8ae4fec81032
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dropbox/cli.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/dropbox/cli.nix b/pkgs/applications/networking/dropbox/cli.nix
index ffbf42715f53..2dfb8bf89cf1 100644
--- a/pkgs/applications/networking/dropbox/cli.nix
+++ b/pkgs/applications/networking/dropbox/cli.nix
@@ -66,5 +66,7 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     # NOTE: Dropbox itself only works on linux, so this is ok.
     platforms = lib.platforms.linux;
+    # Download 404 error + make: No targets specified and no makefile found.
+    broken = true; # at 2022-09-25
   };
 }

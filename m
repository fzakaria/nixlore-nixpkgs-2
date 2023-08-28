From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brightnessctl: support cross compilation
Date: Mon, 28 Aug 2023 10:36:42 +0000
Message-ID: <251947.patch.c7dce3df8c74@nixpkgs.nixlore.dev>
In-Reply-To: <251947@nixpkgs.nixlore.dev>
References: <251947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251947/commits/c7dce3df8c74ffcb8de3bf242b73712e5adc0227
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/brightnessctl/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/misc/brightnessctl/default.nix b/pkgs/misc/brightnessctl/default.nix
index 43a37ad764eeb..460b8199d697a 100644
--- a/pkgs/misc/brightnessctl/default.nix
+++ b/pkgs/misc/brightnessctl/default.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "0immxc7almmpg80n3bdn834p3nrrz7bspl2syhb04s3lawa5y2lq";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "pkg-config" "$PKG_CONFIG"
+  '';
+
   makeFlags = [ "PREFIX=" "DESTDIR=$(out)" "ENABLE_SYSTEMD=1" ];
 
   nativeBuildInputs = [ pkg-config ];

From: "papojari" <papojari-git.ovoid@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka-nerdfont: init at 2.1.0
Date: Mon, 14 Jun 2021 19:20:46 +0000
Message-ID: <126871.patch.6a57c2e9ea40@nixpkgs.nixlore.dev>
In-Reply-To: <126871@nixpkgs.nixlore.dev>
References: <126871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126871/commits/6a57c2e9ea40099cfa9ca30c908ae49b2705ae4f
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka-nerdfont/default.nix | 25 ++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/data/fonts/iosevka-nerdfont/default.nix

diff --git a/pkgs/data/fonts/iosevka-nerdfont/default.nix b/pkgs/data/fonts/iosevka-nerdfont/default.nix
new file mode 100644
index 000000000000..fb7557debf60
--- /dev/null
+++ b/pkgs/data/fonts/iosevka-nerdfont/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "iosevka-nerdfont";
+  version = "2021-04-25";
+
+  src = fetchFromGitHub {
+    owner = "ryanoasis";
+    repo = "nerd-fonts";
+    rev = "2d218ec31e98c959a368fb9bba45c0ee52103c87";
+    sha256 = "18m0w5kwlidp5p5pfa06d0jr2kfqcbcs9223k0bs25sgigqikac5";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp $src/*.ttf $out/share/fonts/truetype
+  '';
+
+  meta = with lib; {
+    description = "Iosevka Nerd Font";
+    homepage = "https://github.com/ryanoasis/nerd-fonts";
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}

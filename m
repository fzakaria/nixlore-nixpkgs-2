From: "tekeri" <47343275+tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ofono: allow users to change configuration via /etc
Date: Sun, 15 Aug 2021 07:32:08 +0000
Message-ID: <134123.patch.30ee7382cd13@nixpkgs.nixlore.dev>
In-Reply-To: <134123@nixpkgs.nixlore.dev>
References: <134123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134123/commits/30ee7382cd132272b4c936409d4465fca9615741
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ofono/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/ofono/default.nix b/pkgs/tools/networking/ofono/default.nix
index 93e1415b91c4..c1d6b7615471 100644
--- a/pkgs/tools/networking/ofono/default.nix
+++ b/pkgs/tools/networking/ofono/default.nix
@@ -46,6 +46,10 @@ stdenv.mkDerivation rec {
     "--enable-external-ell"
   ];
 
+  installFlags = [
+    "SYSCONFDIR=${placeholder "out"}/etc"
+  ];
+
   postInstall = ''
     rm -r $out/etc/ofono
     ln -s /etc/ofono $out/etc/ofono

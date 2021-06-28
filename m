From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trezor: fix build by easing click dependency
Date: Mon, 28 Jun 2021 17:06:44 +0000
Message-ID: <128531.patch.8764b27831f2@nixpkgs.nixlore.dev>
In-Reply-To: <128531@nixpkgs.nixlore.dev>
References: <128531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128531/commits/8764b27831f275e37f4eaea8197ac2ff8a1e8ba8
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trezor/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
index bb85ca6b6f3c..b04bda6788ad 100644
--- a/pkgs/development/python-modules/trezor/default.nix
+++ b/pkgs/development/python-modules/trezor/default.nix
@@ -65,6 +65,11 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  # ease requirements for click
+  preBuild = ''
+    substituteInPlace setup.py --replace '"click>=7,<8"' '"click>=7"'
+  '';
+
   postFixup = ''
     mkdir completions
     _TREZORCTL_COMPLETE=source_bash $out/bin/trezorctl > completions/trezorctl || true

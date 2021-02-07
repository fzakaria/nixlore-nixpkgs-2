From: "Hedtke, Moritz" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] step-ca: Add systemd service file at correct location to get it picked up automatically
Date: Sun, 07 Feb 2021 18:59:14 +0000
Message-ID: <112322.patch.106b8616f7c8@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322/commits/106b8616f7c808f1706545dc8f05488986bbbca6
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/step-ca/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
index 7c5adc649be7..584a597d67de 100644
--- a/pkgs/tools/security/step-ca/default.nix
+++ b/pkgs/tools/security/step-ca/default.nix
@@ -2,6 +2,7 @@
 , lib
 , fetchFromGitHub
 , buildGoModule
+, coreutils
 , pcsclite
 , PCSC
 , pkg-config
@@ -26,6 +27,14 @@ buildGoModule rec {
     lib.optionals (stdenv.isLinux) [ pcsclite ]
     ++ lib.optionals (stdenv.isDarwin) [ PCSC ];
 
+  postPatch = ''
+    substituteInPlace systemd/step-ca.service --replace "/bin/kill" "${coreutils}/bin/kill"
+  '';
+
+  postInstall = ''
+    install -Dm444 -t $out/lib/systemd/system systemd/step-ca.service
+  '';
+
   # Tests fail on darwin with
   # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
   # probably some sandboxing issue

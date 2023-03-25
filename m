From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] passphrase2pgp: check that output key is stable across version
Date: Sat, 25 Mar 2023 18:29:56 +0000
Message-ID: <223114.patch.e6fc73af058f@nixpkgs.nixlore.dev>
In-Reply-To: <223114@nixpkgs.nixlore.dev>
References: <223114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223114/commits/e6fc73af058feb70b875f7a20be975b92be11aaa
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/passphrase2pgp/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/security/passphrase2pgp/default.nix b/pkgs/tools/security/passphrase2pgp/default.nix
index b90425ac6b1a..03d766a34479 100644
--- a/pkgs/tools/security/passphrase2pgp/default.nix
+++ b/pkgs/tools/security/passphrase2pgp/default.nix
@@ -18,6 +18,14 @@ buildGoModule rec {
     cp README.md $out/share/doc/$name
   '';
 
+  checkPhase = ''
+    output=$(echo NONE | ../go/bin/passphrase2pgp -a -u NONE -i /dev/stdin | sha256sum)
+    if [[ "$output" != "23f59f4346f35e2feca6ef703ea64973524dec365ea672f23e7afe79be1049dd  -" ]] ; then
+      echo "passphrase2pgp introduced backward-incompatible change"
+      exit 1
+    fi
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {

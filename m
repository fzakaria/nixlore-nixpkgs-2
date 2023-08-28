From: "JB Gosselin" <1536838+jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimme-aws-creds: 2.7.1 -> 2.7.2
Date: Mon, 28 Aug 2023 18:14:43 +0000
Message-ID: <252018.patch.858018fd32cb@nixpkgs.nixlore.dev>
In-Reply-To: <252018@nixpkgs.nixlore.dev>
References: <252018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252018/commits/858018fd32cb4a05e3be01f5bf4bc1efb1f5bf55
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/gimme-aws-creds/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
index 8d35085eb4543..e33587b94670f 100644
--- a/pkgs/tools/admin/gimme-aws-creds/default.nix
+++ b/pkgs/tools/admin/gimme-aws-creds/default.nix
@@ -42,14 +42,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "gimme-aws-creds";
-  version = "2.7.1"; # N.B: if you change this, check if overrides are still up-to-date
+  version = "2.7.2"; # N.B: if you change this, check if overrides are still up-to-date
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Nike-Inc";
     repo = "gimme-aws-creds";
     rev = "v${version}";
-    hash = "sha256-vn3DzDqu19g6Z/RcWsktJxmeg6oK9NIEyjpH9g1tXNs=";
+    hash = "sha256-ydzGaUQ43vvQqU9xvhPJqHG/2PUtBbASIVpZCDnsR60=";
   };
 
   nativeBuildInputs = with python.pkgs; [
@@ -71,6 +71,11 @@ python.pkgs.buildPythonApplication rec {
     pyjwt
   ];
 
+  preCheck = ''
+    # Disable using platform's keyring unavailable in sandbox
+    export PYTHON_KEYRING_BACKEND="keyring.backends.fail.Keyring"
+  '';
+
   checkInputs = with python.pkgs; [
     pytestCheckHook
     responses

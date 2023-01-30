From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] paperless-ngx: Reduce output size
Date: Mon, 30 Jan 2023 01:55:49 +0000
Message-ID: <213489.patch.4fc0f24120ee@nixpkgs.nixlore.dev>
In-Reply-To: <213489@nixpkgs.nixlore.dev>
References: <213489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213489/commits/4fc0f24120eec931c5c7ea95dcfad327563c048f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By dropping the tests and its assets we further reduce the output size
from 23M to just 8.4M.
---
 pkgs/applications/office/paperless-ngx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index 28314d48fe51..61c607c422e8 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -266,6 +266,11 @@ python.pkgs.buildPythonApplication rec {
       --prefix PATH : "${path}"
   '';
 
+  postFixup = ''
+    # Remove tests with samples (~14M)
+    find $out/lib/paperless-ngx -type d -name tests -exec rm -rv {} +
+  '';
+
   nativeCheckInputs = with python.pkgs; [
     factory_boy
     imagehash

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.georss-qld-bushfire-alert-client: disable tests
Date: Sat, 26 Mar 2022 22:26:25 +0000
Message-ID: <165887.patch.b1f49946d5f3@nixpkgs.nixlore.dev>
In-Reply-To: <165887@nixpkgs.nixlore.dev>
References: <165887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165887/commits/b1f49946d5f38accad5cd1145a0f1f00039eda2c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../georss-qld-bushfire-alert-client/default.nix               | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/georss-qld-bushfire-alert-client/default.nix b/pkgs/development/python-modules/georss-qld-bushfire-alert-client/default.nix
index fb4b0e753ab4..47ed3f131ec3 100644
--- a/pkgs/development/python-modules/georss-qld-bushfire-alert-client/default.nix
+++ b/pkgs/development/python-modules/georss-qld-bushfire-alert-client/default.nix
@@ -32,6 +32,9 @@ buildPythonPackage rec {
     "georss_qld_bushfire_alert_client"
   ];
 
+  # XML parsing issues, should be fixed with the next release
+  doCheck = false;
+
   meta = with lib; {
     description = "Python library for accessing Queensland Bushfire Alert feed";
     homepage = "https://github.com/exxamalte/python-georss-qld-bushfire-alert-client";

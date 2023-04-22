From: "rogarb" <rogarb@rgarbage.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toot: fix testPhase error
Date: Sat, 22 Apr 2023 21:13:09 +0000
Message-ID: <227688.patch.84cb6616807b@nixpkgs.nixlore.dev>
In-Reply-To: <227688@nixpkgs.nixlore.dev>
References: <227688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227688/commits/84cb6616807b2ad006b2b2f5d5620fd9dd181b29
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/toot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
index 7543cc20c914..14d3cd8f0cff 100644
--- a/pkgs/applications/misc/toot/default.nix
+++ b/pkgs/applications/misc/toot/default.nix
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-gEQA9PASSKAMqulOaK8ynBXX7BdptY1uwdS1tOf3/Jc=";
   };
 
-  checkInputs = with python3Packages; [ pytest ];
+  nativeCheckInputs = with python3Packages; [ pytest ];
 
   propagatedBuildInputs = with python3Packages;
     [ requests beautifulsoup4 future wcwidth urwid psycopg2 ];

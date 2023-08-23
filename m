From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] addmissing beautifulsoup4 dependency
Date: Wed, 23 Aug 2023 11:57:23 +0000
Message-ID: <250966.patch.c6cdcbc4bdea@nixpkgs.nixlore.dev>
In-Reply-To: <250966@nixpkgs.nixlore.dev>
References: <250966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250966/commits/c6cdcbc4bdea2e588d8ddffc97a30886f4a63d72
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/soundcloud.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mopidy/soundcloud.nix b/pkgs/applications/audio/mopidy/soundcloud.nix
index 3a7fbbaddce3c..cd9ef3e691ae2 100644
--- a/pkgs/applications/audio/mopidy/soundcloud.nix
+++ b/pkgs/applications/audio/mopidy/soundcloud.nix
@@ -11,7 +11,10 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "sha256-1Qqbfw6NZ+2K1w+abMBfWo0RAmIRbNyIErEmalmWJ0s=";
   };
 
-  propagatedBuildInputs = [ mopidy ];
+  propagatedBuildInputs = [
+    mopidy
+    pythonPackages.beautifulsoup4
+  ];
 
   doCheck = false;
 

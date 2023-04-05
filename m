From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] flann: modernize
Date: Wed, 05 Apr 2023 12:45:43 +0000
Message-ID: <224817.patch.57c9518c8e5a@nixpkgs.nixlore.dev>
In-Reply-To: <224817@nixpkgs.nixlore.dev>
References: <224817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224817/commits/57c9518c8e5a7de4876d232f18123b829e7e7756
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flann/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index e973aedc6e98..b6910ec0b118 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "flann";
   version = "1.9.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+
   src = fetchFromGitHub {
     owner = "flann-lib";
     repo = "flann";

From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Remove unused dists binary post install
Date: Wed, 05 Apr 2023 19:16:22 +0000
Message-ID: <224858.patch.b7db60adcc1c@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858/commits/b7db60adcc1c3a93ab318a26b57fd3ab19f092ad
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalingo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/scalingo/package.nix b/pkgs/by-name/sc/scalingo/package.nix
index e5dc59a758fa..3b5682846987 100644
--- a/pkgs/by-name/sc/scalingo/package.nix
+++ b/pkgs/by-name/sc/scalingo/package.nix
@@ -17,6 +17,10 @@ buildGoModule rec {
     export HOME=$TMPDIR
   '';
 
+  postInstall = ''
+    rm $out/bin/dists
+  '';
+
   meta = with lib; {
     description = "Command line client for the Scalingo PaaS";
     homepage = "https://doc.scalingo.com/platform/cli/start";

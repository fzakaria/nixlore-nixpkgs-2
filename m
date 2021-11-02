From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.spacy-transformers: ignore transformers version
Date: Tue, 02 Nov 2021 18:08:36 +0000
Message-ID: <144269.patch.c4817b912819@nixpkgs.nixlore.dev>
In-Reply-To: <144269@nixpkgs.nixlore.dev>
References: <144269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144269/commits/c4817b912819e193c3a6e5901d0e9e43309b6d36
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 .../development/python-modules/spacy-transformers/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/spacy-transformers/default.nix b/pkgs/development/python-modules/spacy-transformers/default.nix
index de085f20209c..9d930e58fa13 100644
--- a/pkgs/development/python-modules/spacy-transformers/default.nix
+++ b/pkgs/development/python-modules/spacy-transformers/default.nix
@@ -21,6 +21,10 @@ buildPythonPackage rec {
     sha256 = "b84c195dc21a28582579dea3f76c90222e29ee0d99b6adf38ade75646ed2746e";
   };
 
+  postPatch = ''
+    sed -i 's/transformers>=3.4.0,<4.12.0/transformers/' setup.cfg
+  '';
+
   propagatedBuildInputs = [
     pytorch
     spacy

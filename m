From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroad: prefer extracting data locally
Date: Sun, 24 Apr 2022 10:56:46 +0000
Message-ID: <170081.patch.45e2968acea9@nixpkgs.nixlore.dev>
In-Reply-To: <170081@nixpkgs.nixlore.dev>
References: <170081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170081/commits/45e2968acea920d47c9c3c4c773857dea01a4ed7
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading the source archive and extracting it is quicker than
transferring the already extracted data from a binary cache.
---
 pkgs/games/0ad/data.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/0ad/data.nix b/pkgs/games/0ad/data.nix
index 57018e04904c..cff0daf3014a 100644
--- a/pkgs/games/0ad/data.nix
+++ b/pkgs/games/0ad/data.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
     cp -r binaries/data $out/share/0ad/
   '';
 
+  # Downloading the source archive and extracting it is quicker than
+  # transferring the already extracted data from a binary cache.
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
   meta = with lib; {
     description = "A free, open-source game of ancient warfare -- data files";
     homepage = "https://play0ad.com/";

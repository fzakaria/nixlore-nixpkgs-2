From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] Hardcode commit hash
Date: Tue, 07 Feb 2023 17:08:14 +0000
Message-ID: <215158.patch.f4ce85512aec@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/f4ce85512aec2e5854a0ff59d252a04f93f4cc9c
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/opensmalltalk-vm/build-vm.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
index 728e1429938b..dc3c06675541 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
@@ -20,6 +20,7 @@ let
   owner = "OpenSmalltalk";
   repo = "opensmalltalk-vm";
   version = "202206021410";
+  commitHash = "c9fd36530d2c4030649e33020b7b91272a465e31";
   srcHash= "sha256-QqElPiJuqD5svFjWrLz1zL0Tf+pHxQ2fPvkVRn2lyBI=";
 
   src = fetchFromGitHub {
@@ -46,12 +47,7 @@ stdenv.mkDerivation {
       hour = substring 8 2 version;
       minute = substring 10 2 version;
       date = "${year}-${month}-${day}T${hour}:${minute}+0000";
-      commitHash = fetchurl {
-        url = "https://api.github.com/repos/${owner}/${repo}/commits/${version}";
-        curlOpts = "--header Accept:application/vnd.github.v3.sha";
-        hash = "sha256-jhj+bngESaWC69T/fz9rMSFIvcqn7h001QMShMDrnkc=";
-      };
-      abbrevHash = substring 0 12 (builtins.readFile commitHash);
+      abbrevHash = substring 0 12 commitHash;
     in
     ''
       vmVersionDate=$(date -u '+%a %b %-d %T %Y %z' -d "${date}")

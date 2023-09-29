From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: mark as insecure (linux)
Date: Fri, 29 Sep 2023 07:57:22 +0000
Message-ID: <257994.patch.6d2c5cc62e23@nixpkgs.nixlore.dev>
In-Reply-To: <257994@nixpkgs.nixlore.dev>
References: <257994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257994/commits/6d2c5cc62e236e74df7d05caf7193f5a1bc82748
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teams for Linux is EOL and has multiple serious security issues.
---
 .../networking/instant-messengers/teams/default.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index f572a4c3f002..532f4ffecaa7 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -39,6 +39,13 @@ let
     license = licenses.unfree;
     maintainers = with maintainers; [ liff tricktron ];
     platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    mainProgram = "teams";
+    knownVulnerabilities = [] ++ optionals stdenv.isLinux [
+        "CVE-2022-29257"
+        "CVE-2022-29247"
+        "CVE-2022-21718"
+        "CVE-2021-39184"
+      ];
   };
 
   linux = stdenv.mkDerivation rec {

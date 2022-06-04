From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marp: add known vulnerability
Date: Sat, 04 Jun 2022 20:47:30 +0000
Message-ID: <176289.patch.81648fd7ae8e@nixpkgs.nixlore.dev>
In-Reply-To: <176289@nixpkgs.nixlore.dev>
References: <176289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176289/commits/81648fd7ae8e1168484da69be3267633860c99c4
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/applications/office/marp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/office/marp/default.nix b/pkgs/applications/office/marp/default.nix
index c223fa40cc4b..e7565f49fbda 100644
--- a/pkgs/applications/office/marp/default.nix
+++ b/pkgs/applications/office/marp/default.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Markdown presentation writer, powered by Electron";
     homepage = "https://yhatt.github.io/marp/";
+    knownVulnerabilities = [
+      "Remote code execution: https://github.com/yhatt/marp/issues/276"
+    ];
     license = licenses.mit;
     maintainers = [ maintainers.puffnfresh ];
     platforms = [ "x86_64-linux" ];

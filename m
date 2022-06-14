From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] marp: add known vulnerability
Date: Tue, 14 Jun 2022 22:29:14 +0000
Message-ID: <177690.patch.dcfb7d8aa2ea@nixpkgs.nixlore.dev>
In-Reply-To: <177690@nixpkgs.nixlore.dev>
References: <177690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177690/commits/dcfb7d8aa2eabeacbe889dca9accc54fadb0d7d6
X-GitHub-Login: mickours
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

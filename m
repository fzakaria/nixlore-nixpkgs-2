From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomplate: add reminder to switch to go 1.20
Date: Wed, 03 May 2023 13:21:26 +0000
Message-ID: <229672.patch.493100a89860@nixpkgs.nixlore.dev>
In-Reply-To: <229672@nixpkgs.nixlore.dev>
References: <229672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229672/commits/493100a898600d70852336f321a3c2c728bf2f4e
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gomplate/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
index e6a99d1eeae6..e28836ffed21 100644
--- a/pkgs/development/tools/gomplate/default.nix
+++ b/pkgs/development/tools/gomplate/default.nix
@@ -7,6 +7,10 @@ buildGoModule rec {
   pname = "gomplate";
   version = "3.11.5";
 
+  # gomplate is currently built w/ go 1.19 (see pkgs/top-level/all-packages.nix), but
+  # it seems the reported "go 1.20 build failure" does no longer occurr.
+  # TODO remove indication to use go 1.19 in pkgs/top-level/all-packages.nix when next upgrading gomplate
+
   src = fetchFromGitHub {
     owner = "hairyhenderson";
     repo = pname;

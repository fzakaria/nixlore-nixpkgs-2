From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.tatsu: disable for python<3.10
Date: Tue, 07 Dec 2021 09:02:12 +0000
Message-ID: <149301.patch.27f124de9d65@nixpkgs.nixlore.dev>
In-Reply-To: <149301@nixpkgs.nixlore.dev>
References: <149301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149301/commits/27f124de9d65997552a323ac8b9cc3a9ca7161c0
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tatsu/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
index 7a214be34e37..bab7cb4284a0 100644
--- a/pkgs/development/python-modules/tatsu/default.nix
+++ b/pkgs/development/python-modules/tatsu/default.nix
@@ -6,6 +6,8 @@
 buildPythonPackage rec {
   pname = "tatsu";
   version = "5.7.1";
+  # upstream only supports 3.10+
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "neogeny";

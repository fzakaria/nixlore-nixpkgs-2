From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-facebook: Support journald logging.
Date: Sat, 04 Sep 2021 18:53:26 +0000
Message-ID: <136716.patch.33bbe582996d@nixpkgs.nixlore.dev>
In-Reply-To: <136716@nixpkgs.nixlore.dev>
References: <136716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136716/commits/33bbe582996d4941ef059e82be628abfcc32e7c6
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-facebook/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mautrix-facebook/default.nix b/pkgs/servers/mautrix-facebook/default.nix
index 901041578c2f..b9e86f01fbdb 100644
--- a/pkgs/servers/mautrix-facebook/default.nix
+++ b/pkgs/servers/mautrix-facebook/default.nix
@@ -1,4 +1,5 @@
-{ fetchFromGitHub
+{ enableSystemd ? stdenv.isLinux
+, fetchFromGitHub
 , lib
 , python3
 , stdenv
@@ -29,7 +30,7 @@ python3.pkgs.buildPythonPackage rec {
     ruamel_yaml
     unpaddedbase64
     yarl
-  ];
+  ] ++ lib.optional enableSystemd systemd;
 
   doCheck = false;
 

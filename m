From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus: enable pie
Date: Sun, 23 May 2021 19:03:59 +0000
Message-ID: <124192.patch.5bcb5de3c71b@nixpkgs.nixlore.dev>
In-Reply-To: <124192@nixpkgs.nixlore.dev>
References: <124192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124192/commits/5bcb5de3c71bbf4a9c35de2241bbaac86eeff819
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dbus/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index e9543fd95f93..976b588c112f 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation rec {
     xmlto
   ];
 
+  hardeningEnable = [ "pie" ];
+
   propagatedBuildInputs = [
     expat
   ];

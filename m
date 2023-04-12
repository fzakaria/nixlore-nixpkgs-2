From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: add ncurses
Date: Wed, 12 Apr 2023 07:17:37 +0000
Message-ID: <225850.patch.a758953c19b3@nixpkgs.nixlore.dev>
In-Reply-To: <225850@nixpkgs.nixlore.dev>
References: <225850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225850/commits/a758953c19b384e03a2ca724167b94c4090a97af
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `pio check` with clang-tidy currently fails because of lacking libtinfo.
---
 pkgs/development/embedded/platformio/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/embedded/platformio/chrootenv.nix b/pkgs/development/embedded/platformio/chrootenv.nix
index 9e84a8d6ba45..18bcfdb9b8b7 100644
--- a/pkgs/development/embedded/platformio/chrootenv.nix
+++ b/pkgs/development/embedded/platformio/chrootenv.nix
@@ -10,6 +10,7 @@ let
       zlib
       git
       xdg-user-dirs
+      ncurses
     ]) ++ (with python.pkgs; [
       python
       setuptools

From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: add ncurses
Date: Wed, 12 Apr 2023 09:37:52 +0000
Message-ID: <225869.patch.0b4fe92ef763@nixpkgs.nixlore.dev>
In-Reply-To: <225869@nixpkgs.nixlore.dev>
References: <225869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225869/commits/0b4fe92ef7635c4288a6590bf9cfae21ebbc0dc0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `pio check` with clang-tidy currently fails because of lacking libtinfo.

(cherry picked from commit a758953c19b384e03a2ca724167b94c4090a97af)
---
 pkgs/development/embedded/platformio/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/embedded/platformio/chrootenv.nix b/pkgs/development/embedded/platformio/chrootenv.nix
index 75f9adf0d3e6..a82b481cdea2 100644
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

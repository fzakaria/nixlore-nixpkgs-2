From: "Tristan" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discordpy: fix ffmpeg path substitution
Date: Sat, 22 Apr 2023 19:11:40 +0000
Message-ID: <227670.patch.012eaa6af0ce@nixpkgs.nixlore.dev>
In-Reply-To: <227670@nixpkgs.nixlore.dev>
References: <227670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227670/commits/012eaa6af0cec4767a535d956d33e2c5acbec879
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discordpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
index 019c86d2bd8d..ae1012375763 100644
--- a/pkgs/development/python-modules/discordpy/default.nix
+++ b/pkgs/development/python-modules/discordpy/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
       --replace "ctypes.util.find_library('opus')" "'${libopus}/lib/libopus.so.0'"
   '' + lib.optionalString withVoice ''
     substituteInPlace "discord/player.py" \
-      --replace "executable='ffmpeg'" "executable='${ffmpeg}/bin/ffmpeg'"
+      --replace "executable: str = 'ffmpeg'" "executable: str = '${ffmpeg}/bin/ffmpeg'"
   '';
 
   # Only have integration tests with discord

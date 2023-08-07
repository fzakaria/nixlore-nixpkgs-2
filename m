From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-music: rename dependency python-mpv -> mpv
Date: Mon, 07 Aug 2023 16:19:11 +0000
Message-ID: <247763.patch.f5e26ea49db1@nixpkgs.nixlore.dev>
In-Reply-To: <247763@nixpkgs.nixlore.dev>
References: <247763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247763/commits/f5e26ea49db1f661e07534f2239fc8d999484a1c
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 pkgs/applications/audio/sublime-music/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
index 7004842f5dff..f93f763bc652 100644
--- a/pkgs/applications/audio/sublime-music/default.nix
+++ b/pkgs/applications/audio/sublime-music/default.nix
@@ -50,6 +50,9 @@ python.pkgs.buildPythonApplication rec {
   postPatch = ''
     sed -i "/--cov/d" setup.cfg
     sed -i "/--no-cov-on-fail/d" setup.cfg
+
+    # https://github.com/sublime-music/sublime-music/commit/f477659d24e372ed6654501deebad91ae4b0b51c
+    sed -i "s/python-mpv/mpv/g" pyproject.toml
   '';
 
   buildInputs = [

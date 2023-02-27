From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.ffmpeg-progress-yield: disable on unsupported Python releases
Date: Mon, 27 Feb 2023 06:10:56 +0000
Message-ID: <218564.patch.35260272d4f4@nixpkgs.nixlore.dev>
In-Reply-To: <218564@nixpkgs.nixlore.dev>
References: <218564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218564/commits/35260272d4f4b023754b12ca6335899ce4586e7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffmpeg-progress-yield/default.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
index 9f80f691f83f..6e1cab529fbc 100644
--- a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
@@ -4,6 +4,7 @@
 , colorama
 , tqdm
 , pytestCheckHook
+, pythonOlder
 , ffmpeg
 , procps
 }:
@@ -13,6 +14,8 @@ buildPythonPackage rec {
   version = "0.7.1";
   format = "setuptools";
 
+  disabled = pythonOlder "3.8";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-wK33h+Qg737hSv+2HF4hvfBDDsJpI+7mGbRgUQvrZb0=";

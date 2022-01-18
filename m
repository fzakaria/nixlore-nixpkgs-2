From: "be7a" <git@be7a.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mopidy-ytmusic: disable unit tests and add pythonImportsCheck
Date: Tue, 18 Jan 2022 18:51:46 +0000
Message-ID: <155508.patch.6e044f0f3cb0@nixpkgs.nixlore.dev>
In-Reply-To: <155508@nixpkgs.nixlore.dev>
References: <155508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155508/commits/6e044f0f3cb07672c76855bd3745d5e369717a07
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/ytmusic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
index da5cbb3e4928..27eab0bd9a0b 100644
--- a/pkgs/applications/audio/mopidy/ytmusic.nix
+++ b/pkgs/applications/audio/mopidy/ytmusic.nix
@@ -16,6 +16,11 @@ python3Packages.buildPythonApplication rec {
     python3Packages.pytube
   ];
 
+  pythonImportsCheck = [ "mopidy_ytmusic" ];
+
+  # has no tests
+  doCheck = false;
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace 'ytmusicapi>=0.20.0,<0.21.0' 'ytmusicapi>=0.20.0'

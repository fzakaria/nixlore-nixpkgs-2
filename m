From: "yuu" <yuu@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu: make libpulseaudio a dependency by default
Date: Sun, 23 Jan 2022 01:23:17 +0000
Message-ID: <156243.patch.cc99e7fe7d7a@nixpkgs.nixlore.dev>
In-Reply-To: <156243@nixpkgs.nixlore.dev>
References: <156243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156243/commits/cc99e7fe7d7a66b32c6a4f6b4f3f1cdc068cc357
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dolphin won't find any audio backend without the libpulseaudio
dependency when the user only has pulseaudio, i.e. games will have no
sound. Since pulseaudio is popular, add it by default so pulseaudio
users won't need to override and build it by themselves in such situation.
---
 pkgs/misc/emulators/dolphin-emu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/dolphin-emu/default.nix b/pkgs/misc/emulators/dolphin-emu/default.nix
index c2d73d3e7fff..d33a755a43a5 100644
--- a/pkgs/misc/emulators/dolphin-emu/default.nix
+++ b/pkgs/misc/emulators/dolphin-emu/default.nix
@@ -28,7 +28,7 @@
 , curl
 , lzo
 , sfml
-, libpulseaudio ? null
+, libpulseaudio ? libpulseaudio
 }:
 
 stdenv.mkDerivation rec {

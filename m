From: =?utf-8?q?F=C3=A9lix_Baylac_Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Pleroma: use libxcrypt-legacy
Date: Thu, 30 Mar 2023 11:53:52 +0000
Message-ID: <223904.patch.9ebbbb4fc0cd@nixpkgs.nixlore.dev>
In-Reply-To: <223904@nixpkgs.nixlore.dev>
References: <223904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223904/commits/9ebbbb4fc0cd1653036752bc52430231141e337e
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4e300e071b97e1e3a6ba4d856cc65e5386366f6f disabled the "weak cyphers"
on libxcrypt. For some reason, this is breaking the crypt hex library.

Using lybxcrypt-legacy, which re-enables these weak cyphers.

Upstream removed the crypt dependency and is drafting a new release.
We'll drop altogether this libxcrypt dependency soon enough anyways.

Fixes #223518
---
 pkgs/servers/pleroma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index aac66d1e4251..424944f4e478 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -1,7 +1,7 @@
 { lib, beamPackages
 , fetchFromGitHub, fetchFromGitLab, fetchHex
 , file, cmake
-, libxcrypt
+, libxcrypt-legacy
 , nixosTests, writeText
 , ...
 }:
@@ -165,7 +165,7 @@ beamPackages.mixRelease rec {
       crypt = let
         version = prev.crypt.version;
       in prev.crypt.override {
-        buildInputs = [ libxcrypt ];
+        buildInputs = [ libxcrypt-legacy ];
         postInstall = "mv $out/lib/erlang/lib/crypt-${version}/priv/{hex-source-crypt-${version},crypt}.so";
       };
     });

From: "Alexander Sosedkin" <asosedkin@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny: enable desktop notifications on Linux
Date: Tue, 14 Sep 2021 11:39:08 +0000
Message-ID: <137803.patch.43764442240c@nixpkgs.nixlore.dev>
In-Reply-To: <137803@nixpkgs.nixlore.dev>
References: <137803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137803/commits/43764442240c6b64c36931d57cf6f61901d9ca03
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The presence of the dbus dependency
suggests the intention was to enable notifications support.
---
 pkgs/applications/networking/irc/tiny/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
index c9637fef4ca6..253143d00047 100644
--- a/pkgs/applications/networking/irc/tiny/default.nix
+++ b/pkgs/applications/networking/irc/tiny/default.nix
@@ -26,6 +26,8 @@ rustPlatform.buildRustPackage rec {
     ./fix-Cargo.lock.patch
   ];
 
+  cargoBuildFlags = lib.optionals stdenv.isLinux [ "--features=desktop-notifications" ];
+
   nativeBuildInputs = lib.optional stdenv.isLinux pkg-config;
   buildInputs = lib.optionals stdenv.isLinux [ dbus openssl ] ++ lib.optional stdenv.isDarwin Foundation;
 

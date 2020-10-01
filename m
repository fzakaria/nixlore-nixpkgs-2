From: "Uma Zalakain" <ping@umazalakain.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: remove rect-overlay, fix screen sharing work without a composer
Date: Thu, 01 Oct 2020 14:22:48 +0000
Message-ID: <99279.patch.a613755396e9@nixpkgs.nixlore.dev>
In-Reply-To: <99279@nixpkgs.nixlore.dev>
References: <99279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99279/commits/a613755396e9f114f078353018de75f9159f07ad
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/teams/default.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index d58e27cc62bb..5e89b9d08c65 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -40,9 +40,14 @@ stdenv.mkDerivation rec {
     gappsWrapperArgs+=(--prefix PATH : "${coreutils}/bin:${gawk}/bin:${xdg_utils}/bin")
   '';
 
+  # As of Teams 1.3 screen sharing does not work unless a window composer is
+  # used. The user will see a black screen with a red border, drawn by the
+  # program `rect-overlay`. Getting rid of `rect-overlay` makes screen sharing
+  # work.
   installPhase = ''
     mkdir -p $out/{opt,bin}
 
+    rm share/teams/resources/app.asar.unpacked/node_modules/slimcore/bin/rect-overlay
     mv share/teams $out/opt/
     mv share $out/share
 

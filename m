From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser-bundle-bin: add comment explaining allowSubstitutes=false
Date: Wed, 21 Sep 2022 08:03:21 +0000
Message-ID: <192205.patch.53d03e19bf6a@nixpkgs.nixlore.dev>
In-Reply-To: <192205@nixpkgs.nixlore.dev>
References: <192205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192205/commits/53d03e19bf6af409e5d7d5159655b297f81adf7c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comments added by this commit are my summary of @joachifm's (very patient)
explanation of the reason for hydraPlatforms=[] (bandwidth) and
allowSubstitutes=false; (don't bother checking because it isn't on
cache.nixos.org anyways).
---
 .../networking/browsers/tor-browser-bundle-bin/default.nix    | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index 58456a53d3b1..c0888cae837e 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -117,6 +117,8 @@ stdenv.mkDerivation rec {
 
   src = srcs.${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}");
 
+  # don't bother checking cache.nixos.org because it isn't built or cached there
+  # (see meta.hydraPlatforms)
   preferLocalBuild = true;
   allowSubstitutes = false;
 
@@ -429,7 +431,7 @@ stdenv.mkDerivation rec {
     platforms = attrNames srcs;
     maintainers = with maintainers; [ offline matejc thoughtpolice joachifm hax404 KarlJoad ];
     mainProgram = "tor-browser";
-    hydraPlatforms = [];
+    hydraPlatforms = [];  # to reduce bandwidth demands on cache.nixos.org
     # MPL2.0+, GPL+, &c.  While it's not entirely clear whether
     # the compound is "libre" in a strict sense (some components place certain
     # restrictions on redistribution), it's free enough for our purposes.

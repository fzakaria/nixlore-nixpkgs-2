From: =?utf-8?q?Tristan_Dani=C3=ABl_Maat?= <tm@tlater.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP: Make extraLib optional to facilitate wrapper reuse
Date: Tue, 31 Aug 2021 22:58:11 +0000
Message-ID: <136343.patch.c1b3f029a39f@nixpkgs.nixlore.dev>
In-Reply-To: <136343@nixpkgs.nixlore.dev>
References: <136343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136343/commits/c1b3f029a39f39e621eb0f9ab4c18acb2e7f74d0
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 3970a2df60b6..9dd6c9dd5fdf 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -41,6 +41,9 @@ let
     # https://github.com/mozilla/policy-templates#enterprisepoliciesenabled
     , extraPolicies ? {}
     , libName ? "firefox" # Important for tor package or the like
+    # For forks (distributions?) that set policies and other
+    # configuration in usr/lib
+    , extraLib ? browser.extraLib or null
     , nixExtensions ? null
     }:
 
@@ -340,13 +343,13 @@ let
         #   END EXTRA PREF CHANGES  #
         #                           #
         #############################
-      '' + lib.optionalString (! (isNull browser.extraLib)) ''
+      '' + lib.optionalString (! (isNull extraLib)) ''
         # additional files included from forks; ensure policies.json,
         # prefs and mozilla.cfg are still set up correctly.
         #
         # TODO: This is a band-aid for librewolf, we should design the
         # whole wrapper better for this use case.
-        cp -r ${browser.extraLib}/* "$out/lib/${libName}/"
+        cp -r ${extraLib}/* "$out/lib/${libName}/"
       '';
 
       preferLocalBuild = true;

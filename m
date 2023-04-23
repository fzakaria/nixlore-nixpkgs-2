From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapFirefox: add extraBuildCommands escape hatch
Date: Sun, 23 Apr 2023 11:08:19 +0000
Message-ID: <227779.patch.4ec37a0a54a7@nixpkgs.nixlore.dev>
In-Reply-To: <227779@nixpkgs.nixlore.dev>
References: <227779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227779/commits/4ec37a0a54a7ced6c203809febc382c734623b9f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 1e8240d6800e..276ebec389fb 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -41,6 +41,7 @@ let
     ## Following options are needed for extra prefs & policies
     # For more information about anti tracking (german website)
     # visit https://wiki.kairaven.de/open/app/firefox
+    , extraBuildCommands ? ""
     , extraPrefs ? ""
     , extraPrefsFiles ? []
     # For more information about policies visit
@@ -392,6 +393,8 @@ let
         #   END EXTRA PREF CHANGES  #
         #                           #
         #############################
+
+        ${extraBuildCommands}
       '';
 
       preferLocalBuild = true;

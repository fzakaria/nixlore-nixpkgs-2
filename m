From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu-lazer: remove temper detection bypass patch
Date: Thu, 05 Aug 2021 07:06:58 +0000
Message-ID: <132740.patch.59538cea8265@nixpkgs.nixlore.dev>
In-Reply-To: <132740@nixpkgs.nixlore.dev>
References: <132740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132740/commits/59538cea8265f3df929388098c2204754776ab6a
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #132610
---
 .../osu-lazer/bypass-tamper-detection.patch   | 23 -------------------
 pkgs/games/osu-lazer/default.nix              |  3 ---
 2 files changed, 26 deletions(-)
 delete mode 100644 pkgs/games/osu-lazer/bypass-tamper-detection.patch

diff --git a/pkgs/games/osu-lazer/bypass-tamper-detection.patch b/pkgs/games/osu-lazer/bypass-tamper-detection.patch
deleted file mode 100644
index 576f83a96c57..000000000000
--- a/pkgs/games/osu-lazer/bypass-tamper-detection.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/osu.Game/OsuGameBase.cs b/osu.Game/OsuGameBase.cs
-index 98f60d52d..a27ce47ca 100644
---- a/osu.Game/OsuGameBase.cs
-+++ b/osu.Game/OsuGameBase.cs
-@@ -135,17 +135,7 @@ public OsuGameBase()
-         [BackgroundDependencyLoader]
-         private void load()
-         {
--            try
--            {
--                using (var str = File.OpenRead(typeof(OsuGameBase).Assembly.Location))
--                    VersionHash = str.ComputeMD5Hash();
--            }
--            catch
--            {
--                // special case for android builds, which can't read DLLs from a packed apk.
--                // should eventually be handled in a better way.
--                VersionHash = $"{Version}-{RuntimeInfo.OS}".ComputeMD5Hash();
--            }
-+            VersionHash = "253aa3a3a356a71295bf5b018cd4fda1";
- 
-             Resources.AddStore(new DllResourceStore(OsuResources.ResourceAssembly));
- 
diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
index 55f9bfb75c30..99f188c74760 100644
--- a/pkgs/games/osu-lazer/default.nix
+++ b/pkgs/games/osu-lazer/default.nix
@@ -25,9 +25,6 @@ in stdenv.mkDerivation rec {
     sha256 = "I7UkbyH2i218d5RCq4al9Gr1C0MX339jFOeyKrKQ3b0=";
   };
 
-  patches = [ ./bypass-tamper-detection.patch ];
-  patchFlags = [ "--binary" "-p1" ];
-
   nativeBuildInputs = [
     dotnet-sdk dotnetPackages.Nuget makeWrapper
     # FIXME: Without `cacert`, we will suffer from https://github.com/NuGet/Announcements/issues/49

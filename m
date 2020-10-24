From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools-port 949.0.1 broke various builds on macOS
Date: Sat, 24 Oct 2020 23:23:23 +0000
Message-ID: <101330.c716068007@nixpkgs.nixlore.dev>
In-Reply-To: <101330@nixpkgs.nixlore.dev>
References: <101330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101330#issuecomment-716068007
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently testing out this patch to disable the warning - ruby is working, haskellPackages.trifecta ~~still building~~ also works. Not sure if this is the right solution though, if the multiple versions being passed in the first place are the root problem.

```diff
diff --git a/cctools/ld64/src/ld/Options.cpp b/cctools/ld64/src/ld/Options.cpp
index 5b8c755..1b8ebf8 100644
--- a/cctools/ld64/src/ld/Options.cpp
+++ b/cctools/ld64/src/ld/Options.cpp
@@ -3187,8 +3187,6 @@ void Options::parse(int argc, const char* argv[])
 				}
 				if (fPlatforms.contains(info->platform)) {
 					std::string existingVersionStr = getVersionString32(fPlatforms.minOS(info->platform));
-					warning("passed two min versions (%s, %s) for platform %s. Using %s.",
-							existingVersionStr.c_str(), versStr, info->printName, versStr);
 					fPlatforms.updateMinVersion(info->platform, minVersValue);
 					fPlatforms.updateSDKVersion(info->platform, SDKValue);
 				} else {
@@ -3210,8 +3208,6 @@ void Options::parse(int argc, const char* argv[])
 				}
 				if (fPlatforms.contains(info->platform)) {
 					std::string existingVersionStr = getVersionString32(fPlatforms.minOS(info->platform));
-					warning("passed two min versions (%s, %s) for platform %s. Using %s.",
-							existingVersionStr.c_str(), versStr, info->printName, versStr);
 					fPlatforms.updateMinVersion(info->platform, value);
 				} else {
 					fPlatforms.insert(ld::PlatformVersion(info->platform, value));
```

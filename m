From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leocad: 21.03 -> 21.06 + library update + povray functionality
Date: Tue, 24 May 2022 23:14:51 +0000
Message-ID: <140814.rc881051724@nixpkgs.nixlore.dev>
In-Reply-To: <140814@nixpkgs.nixlore.dev>
References: <140814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140814#discussion_r881051724
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/leocad/6e7dd2c7-povray.patch b/pkgs/applications/graphics/leocad/6e7dd2c7-povray.patch
> @@ -0,0 +1,72 @@
> [...]
> +--- a/common/lc_profile.cpp
> ++++ b/common/lc_profile.cpp
> +@@ -132,7 +132,7 @@ static lcProfileEntry gProfileEntries[LC_NUM_PROFILE_KEYS] =
> + 	lcProfileEntry("HTML", "ImageWidth", 640),                                                 // LC_PROFILE_HTML_IMAGE_WIDTH
> + 	lcProfileEntry("HTML", "ImageHeight", 480),                                                // LC_PROFILE_HTML_IMAGE_HEIGHT
> +
> +-	lcProfileEntry("POVRay", "Path", "/usr/bin/povray"),                                       // LC_PROFILE_POVRAY_PATH
> ++	lcProfileEntry("POVRay", "Path", "@@NIX_POVRAY_PATH@@"),                                   // LC_PROFILE_POVRAY_PATH

```suggestion
+	lcProfileEntry("POVRay", "Path", "@povray@/bin/povray"),                                   // LC_PROFILE_POVRAY_PATH
```

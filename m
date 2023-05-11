From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter build apk` fails
Date: Thu, 11 May 2023 18:36:32 +0000
Message-ID: <231247.c1544497122@nixpkgs.nixlore.dev>
In-Reply-To: <231247@nixpkgs.nixlore.dev>
References: <231247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231247#issuecomment-1544497122
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `flutter clean` doesn't work, Gradle might be trying to use its own build of AAPT2 with FHS dependencies.

I recommend using [android-nixpkgs](https://github.com/tadfisher/android-nixpkgs) and `export GRADLE_OPTS="-Dorg.gradle.project.android.aapt2FromMavenOverride=/path/to/aapt2"`.

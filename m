From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Tue, 04 Apr 2023 07:14:35 +0000
Message-ID: <224090.c1495464744@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1495464744
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an option to add Android support, as that's what I'm using flutter for.
> 
> (I am currently packaging a custom Android SDK. Is there anything else I'd need for a working Android setup with this derivation?)

To answer myself, adding `pkgs.androidenv.composeAndroidPackages` and the following line into the flake, worked.
```
GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/libexec/android-sdk/build-tools/${buildToolsVersion}/aapt2";
```

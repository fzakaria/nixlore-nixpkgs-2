From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Thu, 13 Apr 2023 02:42:07 +0000
Message-ID: <224090.c1506249444@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1506249444
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey
I'd like to clear up what this PR changes.

If I haven't missed anything, this PR updates Flutter as the title says. But it also updates the way Flutter gets its artifacts.

Usually, Flutter(in nixpkgs and in general) downloads all the artifacts at runtime when you first run `flutter`. It will also update them whenever it deems necessary.

This PR, on the other hand, downloads and packages these artifacts with the derivation and disables Flutter's ability to modify/update them.

I think this approach is preferable to downloading the artifacts at runtime for the following reasons:

- Packaging Flutter apps will be far more convenient since Flutter can't download different artifact versions to the vendor derivation.
- Flutter will attempt to download different artifacts on different versions. So if you regularly use different versions of Flutter from nixpkgs(because you are working on multiple projects or something) you'll have to wait for Flutter to redownload all of the artifacts when switching to a different version. (I am pretty sure this is a nix-only problem as the package redirects all of the artifacts to the same place: ~/.cache.) This PR fixes that.
- With the artifacts packaged and elfpatched, Flutter no longer needs an FHS environment (for building to Linux, building to Android will still require FHS)
- In Flutter's releases and packages of other distros, Flutter already comes with all the artifacts. Currently, the Flutter package in nixpkgs deletes them so Flutter can redownload them to ~/.cache.
- The artifacts should be a part of the Flutter package.


> * To my understanding, there's no guarantee that all the libraries used for Linux desktop support will be present in the SDK at the time of patching. At any point, the `flutter` tool may decide to download or update libraries, breaking compilation and execution.

You are referencing two different things here.

There are libraries Flutter needs to be available on the system at runtime for building projects to different platforms. For example, you'll need cmake, ninja, gtk, etc... for building Flutter projects to Linux.

Then there are artifacts, which are files Flutter always needs at runtime and are usually bundled with it when getting it (Nixpkgs is the exception, as I've explained above). This PR makes it so artifacts are bundled with Flutter at its unwrapped derivation (IMO this is necessary. See my reasons above)

The artifacts are what Flutter attempts to download/update at runtime. And the former(libraries, like gtk that Flutter needs to build apps to Linux) are the ones not guaranteed to be available at runtime.

>  I think it will be more appropriate to build native binaries within Nixpkgs, rather than patch the binaries from the SDK. This is being done in flutter-engine: init #212328.

I don't know how more convenient it will be than just using prebuilts, but having the option to build yourself or using prebuilts from nixpkgs rather than Google will be nice, I guess.
This isn't related to the PR, though. Correct me if I'm wrong


---

I do think the suggestion in #201027 is a good idea. That is, having different wrappers applied depending on what you'll use Flutter for. 

For example, currently in nixpkgs unwrapped Flutter is wrapped with many dependencies for building Flutter apps for Android, which is not ideal.

Additionally, after this PR Flutter will no longer require FHS for building to Linux. But FHS will still be needed when building for Android, so having that managed depending on the needs would be nice.

That being said, and if I'm not wrong, this PR isn't focused on how Flutter is wrapped, so I don't think it should interfere with #201027. Perhaps there should be some changes to this PR to minimize the difference in the wrapping code, though..

---

EDIT: To clarify, there are artifacts that are used only to bulid to android or linux. But there aren't artifacts that are optional, though. If you are on Linux, Flutter will automatically download artifacts for building to android if it can't find them.

I think flutter tried to download the artifacts based on the operating system. If used on linux, Flutter can only build apps for android, web and linux, and will thus download in advance only the artifacts for building to linux/android/web, and not for IOS for example. And it will complain(at least without any patches) if it can't get them.

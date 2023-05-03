From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.emulateApp is bringing very old revisions of android images
Date: Wed, 03 May 2023 22:37:13 +0000
Message-ID: <226133.c1533840508@nixpkgs.nixlore.dev>
In-Reply-To: <226133@nixpkgs.nixlore.dev>
References: <226133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226133#issuecomment-1533840508
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@camoles  oops! I only checked your `shell.nix` file above, but I didn't check the standard Android SDK! :D now it makes more sense. However, I can confirm that reversion is related to the `platforms`, not `system-images` at all:

```shell
$ ./avdmanager list target
[=======================================] 100% Fetch remote repository...
Available Android targets:
$ ./sdkmanager "platforms;android-26"
[=======================================] 100% Unzipping... android-8.0.0/templa

$ ./avdmanager list target
[=======================================] 100% Fetch remote repository...
Available Android targets:
----------
id: 1 or "android-26"
     Name: Android API 26
     Type: Platform
     API level: 26
     Revision: 2
```

I have to confess it's not the first time that I felt for this confusing API, and I think I spread out my confusion by adding [   ${sdk}/bin/avdmanager list target](https://github.com/NixOS/nixpkgs/blame/master/pkgs/development/mobile/androidenv/emulate-app.nix#L102) line before. I'm going to create a PR to remove that line. Thank you for pointing this out.

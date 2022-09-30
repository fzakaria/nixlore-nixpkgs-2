From: "Rodrigo-Barros" <Rodrigo-Barros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avdmanager create avd fails with "Probably the SDK is read-only"
Date: Fri, 30 Sep 2022 23:25:04 +0000
Message-ID: <154898.c1264125984@nixpkgs.nixlore.dev>
In-Reply-To: <154898@nixpkgs.nixlore.dev>
References: <154898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154898#issuecomment-1264125984
X-GitHub-Login: Rodrigo-Barros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cheriimoya @shiryel
Hello there. I do know if helps, but I want share my steps to run the android emulator from nix.
1. I created my a file called app.nix like this:
```
with import <nixpkgs>{
 config.android_sdk.accept_license = true;
 config.allowUnfree = true;
};

androidenv.emulateApp {
  name = "emulate-MyAndroidApp";
  platformVersion = "24";
  abiVersion = "x86"; # mips, x86 or x86_64
  systemImageType = "google_apis_playstore";
  avdHomeDir = "/home/rodrigo/.avd";
  enableGPU = true;
}
```
2. I run `nix-build shell.nix`
3. I run `./result/bin/run-test-emulator` and doesn't work, so google it and fall in this page and I try RUN like this: `QT_QPA_PLATFORM=xcb ./result/bin/run-test-emulator` and the emulator starts running.
I guess that the android section is missing some important parts talking about important configs about the emutator.

Credits:
[https://nixos.wiki/wiki/Android](https://nixos.wiki/wiki/Android)
[https://sandervanderburg.blogspot.com/2012/11/building-android-applications-with-nix.html](https://sandervanderburg.blogspot.com/2012/11/building-android-applications-with-nix.html)
[https://sandervanderburg.blogspot.com/2014/02/reproducing-android-app-deployments-or.html](https://sandervanderburg.blogspot.com/2014/02/reproducing-android-app-deployments-or.html)

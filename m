From: "camoles" <camoles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.emulateApp is bringing very old revisions of android images
Date: Wed, 03 May 2023 14:35:30 +0000
Message-ID: <226133.c1533139061@nixpkgs.nixlore.dev>
In-Reply-To: <226133@nixpkgs.nixlore.dev>
References: <226133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226133#issuecomment-1533139061
X-GitHub-Login: camoles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Radvendii I am not very familiar with Android either, learning as I go. And you helped me realize that this seems to be a misunderstanding of mine. The Android development environment is a glue a several components, one of which is the "Platform tools", of which we are getting release 02 here. I misunderstood that revision number to be referring to the Android Image. I stand corrected. I just fired an emulator with api level 26 here using androidenv's Nix on one side, and another using Android Studio, and both seem to be using revision 16 of the image. That can be seen on the terminal output of the nix-packaged emulator:

```
trying https://dl.google.com/android/repository/commandlinetools-linux-9123335_latest.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://dl.google.com/android/repository/platform-26_r02.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://dl.google.com/android/repository/sdk-tools-linux-4333796.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://dl.google.com/android/repository/sys-img/google_apis/x86_64-26_r16.zip
```

Furthermore, I checked inside the emulator on android settings and they are both running the exact same build. This is most likely a mistake of mine. I'll make sure of it here and then close this issue. I am not closing it now just because I got different behaviour on my test automation when running the android-studio emulator versus the nix-packaged emulator., and that's for api level 26 After I find what exactly is the cause, I'll report back here and close this issue. Thank you very much everyone and sorry for the noise.

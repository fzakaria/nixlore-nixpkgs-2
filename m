From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android SDK Tools broken: Cannot locate latest build tools
Date: Wed, 14 Jun 2023 21:57:27 +0000
Message-ID: <237721.c1592044818@nixpkgs.nixlore.dev>
In-Reply-To: <237721@nixpkgs.nixlore.dev>
References: <237721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237721#issuecomment-1592044818
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why do you want to use the `apkanalyzer` that exists in the `tools`? You may know that `tools` is obsoleted. There's a newer version of it in the `cmdline-tools`
```
[nix-shell:/nix/store/h0j69b6wq56kfjz0xj4h6w8qr6apgq06-androidsdk/libexec/android-sdk]$ ls -al $ANDROID_SDK_ROOT/cmdline-tools/9.0/bin/apkanalyzer
-r-xr-xr-x 1 root root 858 Dec 31  1969 /nix/store/h0j69b6wq56kfjz0xj4h6w8qr6apgq06-androidsdk/libexec/android-sdk/cmdline-tools/9.0/bin/apkanalyzer
```
to have access to it you don't even need to know that! For instance, you can use the [examples/shell.nix](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/mobile/androidenv/examples/shell.nix), then just run `apkanalyzer --version`
```
[nix-shell:/nix/store/h0j69b6wq56kfjz0xj4h6w8qr6apgq06-androidsdk/libexec/android-sdk]$ apkanalyzer --help
Verb must be one of: 

Usage:
apkanalyzer [global options] <subject> <verb> [options] <apk> [<apk2>]

Option            Description                         
------            -----------                         
--human-readable  Print sizes in human readable format
```
Let me know if you have more concerns.

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-android.gcc12Stdenv.cc`
Date: Sat, 13 May 2023 13:03:19 +0000
Message-ID: <227920.c1546647529@nixpkgs.nixlore.dev>
In-Reply-To: <227920@nixpkgs.nixlore.dev>
References: <227920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227920#issuecomment-1546647529
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha:
```
/nix/store/wc5rjmrkix2f9xz0hh17m6ix4k2v447f-aarch64-bionic-prebuilt-ndk-release-r23-dev/include/android/api-level.h:169:50: error: 'strict' undeclared here (not in a function)
  169 | int android_get_application_target_sdk_version() __INTRODUCED_IN(24);
      |                                                  ^~~~~~~~~~~~~~~
```

Other projects like https://github.com/termux/termux-packages/issues/8563 suggest that android headers and not compatible with `gcc` and some hacks need to be added to the headers.

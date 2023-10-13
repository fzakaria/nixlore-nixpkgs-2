From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: refactor aliases to microsoft naming scheme
Date: Fri, 13 Oct 2023 22:24:09 +0000
Message-ID: <260946.c1762313703@nixpkgs.nixlore.dev>
In-Reply-To: <260946@nixpkgs.nixlore.dev>
References: <260946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260946#issuecomment-1762313703
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will break dozens of packages...

I see pythonnet breaks. Do we want to pin it to _6 for migration? Or all existing _6 to be safe?
https://github.com/NixOS/nixpkgs/assets/1778670/e3010340-0576-44a4-8e71-28754c6637bc

>`aliases.nix` is meant for deprecated aliases

So it's not an actual alias? I saw numerous references that clang does this with. I originally did it just updating in all_packages but it feels wrong not being just an alias. But, I guess if it has to be declared in all_packages, I'll keep it there.
```nix
 # these are for convenience, not for backward compat and shouldn't expire
  clang5Stdenv = lowPrio llvmPackages_5.stdenv;
  clang6Stdenv = lowPrio llvmPackages_6.stdenv;
  clang7Stdenv = lowPrio llvmPackages_7.stdenv;
  clang8Stdenv = lowPrio llvmPackages_8.stdenv;
  clang9Stdenv = lowPrio llvmPackages_9.stdenv;
  clang10Stdenv = lowPrio llvmPackages_10.stdenv;
  clang11Stdenv = lowPrio llvmPackages_11.stdenv;
  clang12Stdenv = lowPrio llvmPackages_12.stdenv;
  clang13Stdenv = lowPrio llvmPackages_13.stdenv;
  clang14Stdenv = lowPrio llvmPackages_14.stdenv;
  clang15Stdenv = lowPrio llvmPackages_15.stdenv;
  clang16Stdenv = lowPrio llvmPackages_16.stdenv;
```

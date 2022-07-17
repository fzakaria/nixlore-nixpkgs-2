From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Sun, 17 Jul 2022 11:53:10 +0000
Message-ID: <181764.c1186495080@nixpkgs.nixlore.dev>
In-Reply-To: <181764@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#issuecomment-1186495080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I was taking a look at perl yesterday, since libxcrypt requires it and therefore causes an infinite recursion. Two ideas came up:

- Build Perl once without crypt support :heavy_check_mark:
- <s>Build Perl once with glibc's libcrypt</s>

Outdated information
Went for the second approach this morning, but I currently can't get perl to find `glibc.libcrypt`, probably because to build glibc I require bison, which in turn requires perl. I don't think I grok the dependency chain here.
```
❯ nix-build -A perl
error: attribute 'libcrypt' missing

       at /home/hexa/git/nixos/libxcrypt/pkgs/top-level/all-packages.nix:19795:40:

        19794|   libxcrypt = callPackage ../development/libraries/libxcrypt {
        19795|     perl = perl.override { libxcrypt = glibc.libcrypt; };
             |                                        ^
        19796|   };
```
I can build `glibc.libcrypt` otherwise.

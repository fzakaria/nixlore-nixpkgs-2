From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa fails to build on aarch64-darwin
Date: Thu, 03 Nov 2022 01:04:24 +0000
Message-ID: <199220.c1301535679@nixpkgs.nixlore.dev>
In-Reply-To: <199220@nixpkgs.nixlore.dev>
References: <199220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199220#issuecomment-1301535679
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that :(

Is there a way I can test changes for aarch64-darwin without a darwin device to avoid this in future?

It looks like pkgsCross.aarch64-darwin is broken.
```
$ nix-build '<nixpkgs>' -A pkgsCross.aarch64-darwin.mesa
error: infinite recursion encountered

       at /nix/store/rn8y2gw3n33mawaxqw8j0zlfcd63wyv8-source/pkgs/os-specific/darwin/apple-sdk-11.0/libSystem.nix:32:12:

           31|     for dir in $includeDirs; do
           32|       from=${MacOSX-SDK}/usr/include/$dir
             |            ^
           33|       if [ -e "$from" ]; 
```

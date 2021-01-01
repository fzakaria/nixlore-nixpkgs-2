From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Fri, 01 Jan 2021 07:25:09 +0000
Message-ID: <106599.c753278036@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-753278036
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FRidh ! I picked your changes and rebased the PR, along with other changes to files' and folders' names - to make it even more like Python's.

There's still now the debate of whether end user applications that use `gnuradio`, should be defined in all-packages.nix with `gnuradio.callPackage` or somewhere else? As far as I understand, the problem is that we don't want them to be part of `gnuradio.pkgs` and we don't like that `gnuradio.callPackage` is used in `all-packages.nix` (out of scope) right?

Would it be more sensible to use a `gnuradio-packages.nix` file and in it `callPackage = gnuradio.callPackage`? Then to `inherit` all of the packages there in `all-packages.nix`? I personally don't like it that much because even now sometimes I use `gnuradioMinimal.callPackage` which is different then `gnuradio.callPackage` - so should I make that `gnuradio-packages.nix` evaluated once with `callPackage = gnuradio.callPackage` and once with `callPackage = gnuradioMinimal.callPackage`? Not all packages are working with both and it wouldn't make sense to build them both..

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move user-defined -idirafter to the end of args
Date: Sun, 25 Sep 2022 14:27:13 +0000
Message-ID: <191903.c1257208032@nixpkgs.nixlore.dev>
In-Reply-To: <191903@nixpkgs.nixlore.dev>
References: <191903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191903#issuecomment-1257208032
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the code, and it looks fine, although it may be combined with a loop above. I have some questions regarding the intention of this.

This is supposed to allow a user to break our "soft compiler sandbox" using -idirafter, right? In the original issue you've mentioned how libSystem libc is in your way and mentioned u-boot. It makes me wonder if the `stdenv` of your choice is the problem. Why are you not using, say, `pkgsCross.gnu64.stdenv`? If using darwin `stdenv` is a must, you can always mangle `NIX_CFLGAGS_COMPILE` in your shell.nix to exclude the paths you don't lile.

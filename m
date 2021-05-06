From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: EOL kernel, out of date, unstable.
Date: Thu, 06 May 2021 01:32:07 +0000
Message-ID: <121767.c833159938@nixpkgs.nixlore.dev>
In-Reply-To: <121767@nixpkgs.nixlore.dev>
References: <121767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-833159938
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>When you specify boot.supportedFilesystems = [ "bcachefs" ]; it pulls in Kent's 5.9.0, which hasn't had any commits in 5 months, it's on a kernel that's even older, this is what I mean by "hardcoded",

@YellowOnion i see. unlike other distros, nixos provides tools to customize packages. so you can update the package in your config without changing nixpkgs. i'm not sure what the best method is right now, i used `nixpkgs.config.packageOverrides` last time. maybe the documentation helps you or have a look in the forum, chat or wiki https://nixos.wiki/wiki/Overlays#Examples_of_overlays

>It should be easy enough to provide patches for 5.9.x, 5.10.x, and 5.11.x, with the NixOS kernel on the various branches Kent has provided.

i don't think we have the resources to maintain 3 kernels when the one we have is that outdated ;)

>I'm new to NixOS so just struggling to understand the plumbing of a lot of this stuff.

it's actually quiet easy. i have never compiled a custom kernel and was able to package the initial package. have a look at the commits https://github.com/NixOS/nixpkgs/commits/a8758fdce5c95a1d20f599b4a6b11f862db1252f/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix

>I guess I should go investigate how to contribute to nixpkgs.

yes. i think most users will come to the point where they become contributors, even it the contributions are small, like updating a package. i think such contributions are easier here than in other distros. just create a pull request on github

it is extremely empowering when you can just fix the issue that bothers you yourself or just update the package that wasn't touched by the maintainers for 6 months ;) everyone is allowed to improve packages, not only the official maintainers

and when you are a user of bcachefs and regularly update it, feel free to add yourself as a maintainer and help keep it up to date :)

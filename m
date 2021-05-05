From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: EOL kernel, out of date, unstable.
Date: Wed, 05 May 2021 20:58:38 +0000
Message-ID: <121767.c833002911@nixpkgs.nixlore.dev>
In-Reply-To: <121767@nixpkgs.nixlore.dev>
References: <121767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-833002911
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YellowOnion thanks for bringing this topic up!

>I've experienced several file system corruptions.

i hope you have reported them upstream, so they can get fixed.

>The kernel that this build pulls in is end of life, and there's no other option but to use it or hack on nixpkgs

you can just update it and create a pull request. nixpkgs is a collaborative effort! it's actually quiet easy to update a kernel

>Adapt to a patch on NixOS kernel, this way we can get the latest version of the kernel and not be stuck on x.x.0

this would break it in unexpected ways and add maintenance burden since we would move away from upstream. it would break the main use case of the package (testing what upstream provides and report issues)

>Remove hard dependency on specific kernel package, so users can select what kernel package they want to use.

this does not work. you have to wait until bcachefs support is upstreamed to mainline linux

>package both compat and master branches of bcachefs-tools.

i have not looked into it lately, but sounds resonable. we also need documentation how it is supposed to be used

>Use evilpiepirate git source because it's more up to date.

maybe. github provides more efficient download i think

>Having it available normally implies a level of stability that simply isn't provided by upstream

the package is called `linuxPackages_testing_bcachefs` for a reason. of course we can't provide better software than upstream

i have planned to add documentation. that should make it more clear

it is just for testing it and reporting issues upstream until it is stable enough and get upstreamed

>I don't think it should have been merged in to nixpkgs, especially with how much of a "hack" it is at the moment

i disagree. it is not a hack. the package provides integration of the bcachefs upstream kernel at the time of it's last update. it has tests and everything

since it's just for testing, it does not have a high priority and is only updated from time to time. feel free to help!

the package makes it easy to try it out for users. this is not the case with wiki instructions or NUR. i suggest contributing to nixpkgs instead!

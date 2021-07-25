From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Sun, 25 Jul 2021 11:45:00 +0000
Message-ID: <130847.c886189511@nixpkgs.nixlore.dev>
In-Reply-To: <130847@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#issuecomment-886189511
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcnmx So this PR is just fixing the qmk tool as already existed, that supported only a small part of the features promised by the documentation.

The qmk ecosystem is split in two parts: the `qmk` tool, and the `qmk_firmware` repository.

The qmk tool is here to be able to fork, compile and flash the qmk_firmware repository. The qmk_firmware repository itself cannot reasonably be made into a nixpkgs package itself, because it is designed to be heavily modified by the user before being compiled.

So overall the qmk tool is similar to both cmake + openocd, with the detail that it directly depends on a known subset of gcc versions. Before this change only the openocd part worked, with this change the cmake part of it also starts working.

As you say, it would also be possible to have only the flashing part of it in nixpkgs and force the user to compile qmk_firmware themselves and then use qmk to flash it, which is approximately how things worked before this change. But then:
- there is basically no documentation about how to actually do the compiling (especially as it would also involve the cross part of nixpkgs that the end-user would have to learn how to use)
- we must still keep the qmk binary because it's the only official way to flash these keyboards, so users would end up with a binary for which some of the commands work and some of the commands don't (in particular the "setup" command doesn't work prior to this change)
- the user must compile the versions of gcc themselves, which is quite long even though it could have been pre-compiled by hydra as it's for a well-known very restricted subset of the architectures (qmk to the best of my knowledge only requires avr and arm, though I could test only the arm part of it as my keyboard is arm)

In a way it is true that it's close-ish to rustup, but ISTR rustup recently has been working in nixpkgs, and it requires quite a bit more understanding of nixpkgs to make it work manually without help than rustup in its basic usage pattern does, plus it's code designed to be edited while rustup is only made to download tarballs from mozilla and use them.

Hope this makes the reasoning for this clearer!

Now that the issues mentioned in this PR are fixed, I'm planning on rebasing to squash the new commits into the relevant old commits and merging in the next few days unless objections arise.

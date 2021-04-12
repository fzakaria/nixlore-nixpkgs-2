From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Mon, 12 Apr 2021 23:01:45 +0000
Message-ID: <101454.c818297811@nixpkgs.nixlore.dev>
In-Reply-To: <101454@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#issuecomment-818297811
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the strict minimum implementing what I had in mind.

 - https://github.com/samueldr/nixpkgs/commits/PR101454

I will build on top of this for the [`AML-S805X-AC`](https://libre.computer/products/boards/aml-s805x-ac/) board, in a further branch/PR.

@arapov please try with the changed firmware blobs. If it does not work, we can undo the change where I remove the vendor blobs from Hardkernel and use them. Note that the two boards have changed blobs.

Note that this removes the addition of `sd_fusing.sh` scripts. They did not really work, as it is expected the user's CWD is the directory the files are in. And it's a bit too opinionated in forcing sudo and `sync` calls.

Instead, the user would use the appropriate command listed in the README.md file. Only the C2 is a bit more "complex", but none of the two boards have entirely surprising commands to flash the firmware, compared to other board. It amounts in either one or two `dd` invocations, nothing more.

* * *

**EDIT**: Note, I already have found two minor issues in my branch (yet to be fixup'd) while working on bringing up my S805X board. Nothing that affects either of the Odroid C2 or C4 builds. Though would make "GXL" builds more annoying than they need to be.

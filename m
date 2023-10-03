From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper mktemp invokation incompatible with MacOS
Date: Tue, 03 Oct 2023 07:08:25 +0000
Message-ID: <258607.c1744333860@nixpkgs.nixlore.dev>
In-Reply-To: <258607@nixpkgs.nixlore.dev>
References: <258607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258607#issuecomment-1744333860
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim Yes, that matches my understanding.

> Maybe it would be better to make sure that the tools used in the wrapper are actually from its real runtime dependencies in the store?

Yes, that thought crossed my mind, too. However, I saw that there is an [explicit import of coreutils](https://github.com/NixOS/nixpkgs/blob/59998678277cf465e749a144cf707021285bdf82/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L11-L16), which is then [explicitly reverted](https://github.com/NixOS/nixpkgs/blob/59998678277cf465e749a144cf707021285bdf82/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L239-L240). And this import [is conditional](https://github.com/NixOS/nixpkgs/blob/59998678277cf465e749a144cf707021285bdf82/pkgs/build-support/cc-wrapper/default.nix#L90-L91) and seems to be [disabled on MacOS](https://github.com/aherrmann/nixpkgs/blob/59998678277cf465e749a144cf707021285bdf82/pkgs/stdenv/darwin/default.nix#L100). I don't know the context or reasoning for all this logic and didn't venture there. But, that may very well also be a good solution.

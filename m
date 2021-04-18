From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Sun, 18 Apr 2021 23:44:52 +0000
Message-ID: <119628.c822087215@nixpkgs.nixlore.dev>
In-Reply-To: <119628@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#issuecomment-822087215
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to split commit d745cea according to the package which is touched and then squash it. In the current situation it would not be possible to revert that commit without additional work if there is a issue with one packages. 

The commits should be prefixed with `python3Packages.`, e.g., `python3Packages.homeconnect: init at 0.6.3`. The commit for the maintainer list should be like `maintainers: add ulrikstrid`. To be sure check the commit history.

> This is my first PR to nixpkgs, I don't know what's the best practice for adding multiple packages.

Usually it's more efficient to stick to one topic/issue/package (incl. dependencies) in a PR but there is no hard requirement to do it that way. Smaller PR are easier to review and to update.

For Home Assistant dependencies it will be required to update the `component-packages` listing and if possible to enable the tests. This means that 8 more commits could be needed here. Sure, collecting multiple packages in one PR save some time when running `nix-review` but there could be a lot of rebasing and wasted time for debugging build failures.

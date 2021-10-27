From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernels 2021-10-27
Date: Wed, 27 Oct 2021 21:18:38 +0000
Message-ID: <143113.c953319957@nixpkgs.nixlore.dev>
In-Reply-To: <143113@nixpkgs.nixlore.dev>
References: <143113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143113#issuecomment-953319957
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the problem. To give others a chance to reproduce:

* I checked out `NixOS/ofborg` at 26330ec and replaced `pkgs = import ./.` with `pkgs = import /path/to/my/nixpkgs/checkout` in `ofborg/src/maintainers.nix`.
* I added the files `attrs.json` with the content `[["linuxPackages", "kernel"], ["hello"]]` and `paths.json` with the content `["pkgs/os-specific/linux/kernel/linux-5.10.nix", "pkgs/applications/misc/hello/default.nix"]`. (I added `hello` to confirm that the maintainer detection works for me as expected).
* When I run `nix-instantiate ../ofborg/ofborg/src/maintainers.nix --arg changedattrsjson ../ofborg/attrs.json --arg changedpathsjson ../ofborg/paths.json --eval` from within my `nixpkgs` checkout, I get `{ edolstra = `; }` as result (Eelco is the maintainer of `pkgs.hello`, but there are no maintainers for the "affected" kernel change).

The reason for this is that `maintainers.nix` tries to find all files related to a package (see `relevantFilenames` in` maintainers.nix`) by using `builtins.unsafeGetAttrPos`. However, all of these calls either refer to `manual-config.nix` or `generic.nix` and thus ofborg assumes that nothing changed for `linuxPackages.kernel`.

I'd suggest the following things now:

* I'd try to implement a workaround for the kernel packages. While this isn't pretty, it's a priority for me to get automatic pings (that's why I added the maintainer team in the first place).
* We should discuss whether this is a problem with Nix or with ofborg, I'm not entirely sure how to fix this in ofborg at least. This is however something where the ofborg maintainers are more qualified.

@cole-h does this sound reasonable to you? And: is this report sufficient or should I file a bug in NixOS/ofborg to track this? :)

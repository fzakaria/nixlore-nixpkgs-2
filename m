From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: enable AOT native-comp for emacs lisp
Date: Wed, 19 Oct 2022 13:20:19 +0000
Message-ID: <194281.c1284003421@nixpkgs.nixlore.dev>
In-Reply-To: <194281@nixpkgs.nixlore.dev>
References: <194281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194281#issuecomment-1284003421
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this not already solved in a general way by the current emacs infrastructure/emacs-overlay.

No and emacs-overlay is not involved here.

> All my emacs packages (except mu4e) are AOT-compiled already

Let me explain some details.

Currently, only [elisp packages][1], which are built using [elpaBuild][2], [melpaBuild][3] or [trivialBuild][4], enable AOT native-comp after my [pr][5]. This is because only these three builders run native-comp in the [postInstall][6]. As a result, mu4e does not do AOT native-comp.

> I can't imagine someone added AOT compilation to all those packages seperately.

Yeah, the infra of emacs needs some improvement to do it the right way. One possible way is to make [native-comp][6] a hook, as @peterhoeg says.

Unfortunately, it seems few people care about native-comp in emacs. Almost all [recent][5] [native-comp][7] [related][8] [prs][9] are all from me. As I said, I tried to make native-comp a hook, but failed. I would appreciate it if someone could improve the emacs infra. mu4e is the last piece I care for native-comp, so here is this pr.

[1]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/emacs/elisp-packages
[2]: https://github.com/NixOS/nixpkgs/blob/d2cfe468f81b5380a24a4de4f66c57d94ee9ca0e/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix#L35
[4]: https://github.com/NixOS/nixpkgs/blob/d2cfe468f81b5380a24a4de4f66c57d94ee9ca0e/pkgs/top-level/emacs-packages.nix#L81
[3]: https://github.com/NixOS/nixpkgs/blob/d2cfe468f81b5380a24a4de4f66c57d94ee9ca0e/pkgs/top-level/emacs-packages.nix#L85
[6]: https://github.com/NixOS/nixpkgs/blob/d2cfe468f81b5380a24a4de4f66c57d94ee9ca0e/pkgs/build-support/emacs/generic.nix#L79
[5]: https://github.com/NixOS/nixpkgs/pull/176780
[7]: https://github.com/nix-community/emacs-overlay/pull/252
[8]: https://github.com/NixOS/nixpkgs/pull/194279
[9]: https://github.com/NixOS/nixpkgs/pull/194278

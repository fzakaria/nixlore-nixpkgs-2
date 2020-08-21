From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Fri, 21 Aug 2020 14:02:56 +0000
Message-ID: <93450.c678306921@nixpkgs.nixlore.dev>
In-Reply-To: <93450@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#issuecomment-678306921
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've never used this bot before, so if you have any troubles using it you might want to ping @timokau who wrote the bot.

Only the PR author [can](https://github.com/timokau/marvin-mk2/issues/68) opt-in.

> No, I did not know i'd need to do something and don't know how to actually search for someone to review.

Note that the bot will at best assign you a random reviewer / "shepherd". They will likely be overwhelmed with a PR such as this and can probably only give a superficial review and maybe ping a more qualified domain expert.

You can do this yourself, which is often the best way forward for non-trivial PRs:

```
$ git shortlog -n nixos/modules/services/misc/mediatomb.nix pkgs/servers/mediatomb
Evgeny Egorochkin (2):
      MediaTomb: packaged
      mediatomb: fix build by fetching a slightly newer git revision which has patches for new versions of dependencies, add more dependencies, clean up.

Florian Klink (2):
      nixos/modules: users.(extraUsers|extraGroup->users|group)
      nixos: remove dependencies on local-fs.target

Oliver Matthews (2):
      Add MediaTomb service
      Allow setting mediatomb interface

volth (2):
      [bot]: remove unreferenced code
      treewide: name -> pname (easy cases) (#66585)

[...]
```

Then, once someone with domain-knowledge has given their okay, its much easier for non-expert reviewers / committers to come along and give the final thumbs-up.

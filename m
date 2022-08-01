From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-initrd-ng: use goblin instead of shelling out to patchelf and friends
Date: Mon, 01 Aug 2022 15:56:44 +0000
Message-ID: <183941.c1201389153@nixpkgs.nixlore.dev>
In-Reply-To: <183941@nixpkgs.nixlore.dev>
References: <183941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183941#issuecomment-1201389153
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Can you elaborate on why you think it's fine? Just for completeness, I'll reiterate my concerns with adding external dependencies.

- We have to keep dependencies up to date, which is historically not done well unless automated.
- It adds more external code that we have to trust is implemented correctly.
- Readers must now seek external documentation to contribute to or understand large parts of the `make-initrd-ng` program. It is no longer self-contained.
- Building `make-initrd-ng` now takes ~12s, compared to < 1s before. This greatly annoys me while iterating on changes to the program. (Maybe we can gets deps built in a separate derivation?)

This isn't to say that these concerns are more significant than (or even as accurate as) the benefits described by @K900. There are even some benefits they haven't mentioned, such as the fact that `make-initrd-ng` now takes literally a tenth as long to run, even less if you disable stripping (though it was already ~1s before). I'm saying that I haven't seen it convincingly argued one way or the other.

I would like to see a clear and well-thought-out argument, even if only a brief one, from someone other than @K900 or myself that attempts to reconcile these concerns with the benefits before we merge.

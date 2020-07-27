From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-unstable: 2020-06-23 -> 2020-07-28
Date: Mon, 27 Jul 2020 11:24:18 +0000
Message-ID: <93945.c664339064@nixpkgs.nixlore.dev>
In-Reply-To: <93945@nixpkgs.nixlore.dev>
References: <93945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93945#issuecomment-664339064
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra we had this discussion in the past and while I understand your concerns, I'm still against it (for now at least) for the following reasons:

* Hydra doesn't have *any* release model. This package in `nixpkgs` is maintained (by me currently), so people don't have to regularly check for new revisions from the git repo. Also, the implementation in `nixpkgs` has an upgrade-path for Hydra's schema change.

* I know that `hydra` can (and probably should) be distributed using flakes. I actually use flakes for a while now and don't get me wrong, I really started to like this. *However* this feature isn't stable yet and I occasionally hit some problems when using `nixUnstable` by default, so the majority of average users can't really use this IMHO (I'd reconsider this as soon as there's a stable `nix` release including flakes (not hidden behind an experimental flag) which landed in a stable NixOS release).

> I don't know how, or if, I could migrate back to an older Hydra.

That's not possible due to the DB schema changes from ~February 2020. But AFAIU Eelco prefers to distribute Hydra using flakes (as mentioned above, this is perfectly understandable, but IMHO not viable for the average users at the moment), not a downgrade to an older Hydra rev.

> Also, we could remove or alias nixHydra after NixOS/hydra#794 gets fixed.

Actually, I'm not sure if we really want to do that: whenever `nixUnstable` gets bumped, Hydra tends to break. This is definetely not a complaint though, I really appreciate your work @edolstra (and I know how time-consuming OSS work can be), but for me as a maintainer of this (legacy) package, such a mechanism would be fairly helpful.

However there are two more things to discuss before merging:

* I think it's better to expose `nixHydra` as `hydra-unstable.passthru.nixHydra`, using this helper-package for *anything* else must not be advertised (which is somehow the case by adding a top-level attribute) IMHO.
* I really need to test if this causes conflicts between the Nix used by Hydra and the Nix used as daemon. @edolstra do you think this can potentially create issues?

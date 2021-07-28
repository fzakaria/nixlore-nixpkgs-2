From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 28 Jul 2021 08:15:49 +0000
Message-ID: <128749.c888110841@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-888110841
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > What does this do that [npmlock2nix](https://github.com/tweag/npmlock2nix) (or one of the other 20 attempts to do npm things with nix) doesn't?
> > > 
> > > 
> > > I think npmlock2nix is doing import from derivation, which this tool does not.
> > 
> > Nope, it doesn't. It works in hydras restricted eval mode. You can use it with IFD if you don't want to copy the lock file into the repo.
> > 
> > Give that this PR proposes yet another big FOD I am really not in favor of this. We already had enough trouble in the Go and Rust world due to these issues.
> > 
> > I was originally planning to propose npmlock2nix for nixpkgs but I want it to be more mature first.
> 
> npmlock2nix is also not a solution just look how large a package-lock.json is: https://github.com/andig/evcc/blob/master/package-lock.json. That might work for projects that have the package-lock.json in the repo but certainly not for nixpkgs. It also still will increase evaluation time due to large dependency graph it needs to process. I don't see any other scalable solution but this fixed-input derivations and maybe recursive nix in the future.

Perhaps we shouldn't add any of those packages to Nixpkgs then. Probably super unpopular opinion but even without flakes we have great mechanism for composition.

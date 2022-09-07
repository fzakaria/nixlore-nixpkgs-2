From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Wed, 07 Sep 2022 07:26:14 +0000
Message-ID: <188272.c1239011153@nixpkgs.nixlore.dev>
In-Reply-To: <188272@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#issuecomment-1239011153
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying this again: If there is nothing new and actionable by Friday (2022-09-09) I will merge this.

You haven’t responded to a few concerns from Sandro and myself. Between us we’ve done the majority of the go maintenance for the last year so I don’t think our concerns should be dismissed.

> > There is no `src` attribute explicitly being set.

> I am not really a fan of this. If I want to access the source files nix is building things from to investigate and debug packages I often use ``nix build .#name.src`` and I would tell people to do that when debugging. Could we add it at least as an alias back to make things more uniform with other packages?

I don’t think this has been addressed?

> Also we need to make sure that it is clear in the documentation that goPackagePath here has nothing to do with buildGoPackage.

Renaming `goPackagePath` to `goModPath`, `goSrcPath` or something else would eliminate any confusion with `buildGoPackage`.

> what is your plan for documentation?

I don’t mind if this PR is merged without docs but I think having docs is a blocker for `gomod2nix`, etc being promoted.

> > oh the whole thing gets stuffed into the toml. src, version and everything. TBH I really don't like this:

> same for me. This is not very great from a reviewers perspective who needs to double check that people did not forgot to update version or some hash.

This hasn’t been addressed. As you asked for something actionable: I’d like to see the src/hash/version not treated as just another dep and be moved to the top of the toml with the other attributes.

I consider this a blocker for merging this PR.

> Did you do some testing with big go.mod files and how they behave like https://github.com/golangci/golangci-lint/blob/master/go.mod and more complex ones like https://github.com/open-policy-agent/gatekeeper/blob/master/go.mod ? Also what if the project uses replace where we can't use go install with the package name?

Sandro's asked about this twice (in this PR and https://github.com/NixOS/nixpkgs/pull/188035#issuecomment-1227681465) and there doesn't seem to have been a response?

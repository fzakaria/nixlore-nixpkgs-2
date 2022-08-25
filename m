From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Thu, 25 Aug 2022 17:34:18 +0000
Message-ID: <188272.c1227571233@nixpkgs.nixlore.dev>
In-Reply-To: <188272@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#issuecomment-1227571233
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Carnix is another one (code generator)

https://github.com/NixOS/nixpkgs/blob/6943487ddeb6dd9c24cca8556d0f823d038a7b0f/pkgs/tools/toml2nix/default.nix#L9

> so is poetry2nix (reads pyproject.toml).

https://github.com/NixOS/nixpkgs/blob/6943487ddeb6dd9c24cca8556d0f823d038a7b0f/pkgs/tools/package-management/nixops/default.nix#L26

Not familiar with these but at a glance they both seem pretty close to a standard package?

> I think it's disingenuous to say that Emacs is easier to inspect visually, the majority of that lives in massive auto generated files. The same goes for Haskell, Node & many more.

They all seem to declare a version that isn't mixed in with it's own deps?

___

> My take is that this whole version in the nix file or not comment is just bike shedding with extremely small practical impact.

> The needs of a packager packaging up an application in a private repo has somewhat different concerns than someone packaging something that is developed entirely outside of the package tree.

> buildGoModule lacks this flexibility which (imo) makes it unusable as a tool to integrate into a typical development workflow.

I'll response to these all at once as it's basically the same point:

Yeah, I agree that buildGoModule isn't fit for dev use outside of nixpkgs and yes, I agree that different packagers have different needs. For packages that are in nixpkgs we don't need (and IMO really don't want) a more complex tool that can be used in multiple ways/styles. We have ~1200 `go` packages and we add more each day. Allowing `go` packaging to become more complicated and more prone to debate doesn't make the lives of the `go` maintainers easier. Same applies for people reviewing `go` package PRs. 

Just to be clear: I'm not objecting to using `gomod2nix` in nixpkgs, I'd just like to only allow one style to be used in nixpkgs that covers all but extreme cases so we have less bike shedding.

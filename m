From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Sun, 03 Oct 2021 12:51:20 +0000
Message-ID: <138407.rc720824519@nixpkgs.nixlore.dev>
In-Reply-To: <138407.rc717591183@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev> <138407.rc717591183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#discussion_r720824519
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1593,7 +1585,7 @@ self: super: {
>  
>    # 2020-12-05: http-client is fixed on too old version
>    essence-of-live-coding-warp = doJailbreak (super.essence-of-live-coding-warp.override {
> -    http-client = self.http-client_0_7_8;
> +    http-client = self.http-client_0_7_9;

> This wouldn't work since it'd break our use of versioned attributes.

We would have to start using the versioned packages differently.  For instance, we'd have to manually add a package to `extra-packages` every time we wanted to use a versioned attribute.

> maybe we should take a step back and talk about stable maintenance more generally? Seems like we are different levels of conservative here.

Yeah, that sounds like a good idea.

We should probably also discuss the general NixOS rules/guarantees for release branches.  Here's my understanding:

- It is never okay to remove derivations/attrs except in exceptional circumstances (like security problems, or non-open-source software that no longer works).
- Major version bumps are never okay, except in exceptional circumstances (like the previous rule).
- Backporting new versions of software at new attr names is generally okay.
- Minor version bumps for bug fixes are okay (although a patch to the current version would be preferred).
- Minor version bumps for new features (not bug fixes) are generally discouraged, although sometimes they happen depending on the maintainer.

Although I don't know if I've ever seen these rules explicitly written down somewhere.  Do you know if these rules are written down anywhere?

From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Sun, 03 Oct 2021 14:38:17 +0000
Message-ID: <138407.rc720838356@nixpkgs.nixlore.dev>
In-Reply-To: <138407.rc717591183@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev> <138407.rc717591183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#discussion_r720838356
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

> I consider it a feature that an eval error is introduced as soon as the versioned attribute is not the latest anymore.

I don't necessarily feel strongly either way. But it does create more work for us, since we always have to fix up these eval errors before merging `haskell-updates` to `master`.  If we instead just added everything we need to `extra-packages`, then we normally wouldn't have to worry about eval errors.  Although this would come at the expense of likely having unused packages accumulate in `extra-packages` over time.

> https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes

Thanks for this link.

This seems to roughly coincide with my last message, except that:

- it doesn't mention anything about removing derivations, or what could be considered an internal-use-only attribute
- it doesn't seem like minor version bumps are discouraged (as long as they are non-breaking for current users).

-------------------------------

So it seems like the things we need to hash out are the following.  I guess this would be a good starting point for an RFC:

- Are the versioned Haskell packages meant for internal-use-only?  Should end users refrain from using them?  Is this documented somewhere?  If this isn't documented anywhere, then I don't we can remove/update versioned Haskell packages in an existing release branch.  It may be possible for a future release as long as we document it clearly in the release notes.
- If the versioned Haskell packages are meant for internal-use-only, then is there some way we can make that more obvious for end-users?  (For instance, changing the names to something like `__lens_0_5_0_0` with two leading underscores.)
- Is there a good reason to even have the versioned attributes generated automatically?  Could we move to manually adding things to `extra-packages`?
- Could we just freeze the versioned packages as well?

----------------------------------

I don't know if I made it clear above, but I am in favor with this approach in general.  I'm just worried about breaking the guarantees that come with the Nixpkgs _release_ branches.

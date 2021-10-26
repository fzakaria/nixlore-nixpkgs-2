From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Tue, 26 Oct 2021 11:02:01 +0000
Message-ID: <138407.rc736409827@nixpkgs.nixlore.dev>
In-Reply-To: <138407.rc717591183@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev> <138407.rc717591183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#discussion_r736409827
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

I personally rely on this behavior (or at least I have in the past).  Also, in all my communications with users of the Haskell infrastructure in Nixpkgs, I've never suggested that the versioned attributes are considered internal (and thus subject to change without notice on the release branches).  As far as I know, there isn't any documentation that suggests these attributes are internal.

However, that's not really my biggest concern.  My biggest concern is that we're breaking the guarantee of the release branches by removing attributes that used to exist.  My understanding is that people use the release branches specifically so they don't have breakage like this.

-----------------------------------------------------------------------------------

It seems like what we're really debating about is whether the versioned Haskell packages are considered internal, and whether they are subject to change (or be removed) at any time on the release branches.

My argument is that we shouldn't change/remove the existing versioned Haskell packages on the 21.05 branch, because there could be users depending on them.

(I'm not necessarily against this frozen package set PR for future release branches, like 21.11.  Although if we do this, we definitely need a warning in the release notes.  I'd also like the attributes to either not be generated at all, or be called something like `__lens_5_0_0_0` instead of `lens_5_0_0_0` to make it more clear that they are internal.)

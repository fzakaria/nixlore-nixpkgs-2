From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Sun, 03 Oct 2021 00:24:54 +0000
Message-ID: <138407.rc720746459@nixpkgs.nixlore.dev>
In-Reply-To: <138407.rc717591183@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev> <138407.rc717591183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#discussion_r720746459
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

> This change does not consider the versioned attributes part of the stable interface of the release branch. This is fair I think: They are mostly not well tested (most probably don't compile) and intended for internal use. 

I don't think this is a reasonable change.  Nowhere in our documentation that suggests that the versioned Haskell packages are internal or not intended for end users.  My communication with users has always suggested that the versioned attributes are completely fine to use.

There is no way this change is okay to make on a release branch.

> If you need a certain version of a package, it is always better to use callHackage.

Some of the versioned packages do have specific fixes in files like `configuration-common.nix`.  This sometimes makes them easier to use than `callHackage`.

--------------------------------------------------------

If we did want to make the versioned packages internal and have people stop using them, the following would be nice to do:

- Go through a release cycle where we have a big warning in the release notes.  
- Possibly put some sort of `builtins.trace` log message on all the versioned packages that aren't in `extra-packages` saying they are not meant to be used.
- Possibly renamed the versioned packaged to something like `__lens_5_0_0` to better indicate that they are internal.
- Possibly just stop generating the versioned packages that aren't in `extra-packages`?  There are only a few tens of lines using versioned packages in `configuration-common.nix` and `configuration-nix.nix`, so adding these by hand shouldn't be too crazy.

--------------------------------------------------

Although, I don't know how I feel about going forward with considering the versioned packages as internal.  Sometimes they are convenient to have.

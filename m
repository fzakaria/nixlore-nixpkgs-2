From: "dalpd" <dalpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.numerals: Disable version checks
Date: Tue, 08 Feb 2022 12:06:31 +0000
Message-ID: <158589.rc801561144@nixpkgs.nixlore.dev>
In-Reply-To: <158589.rc801515056@nixpkgs.nixlore.dev>
References: <158589@nixpkgs.nixlore.dev> <158589.rc801515056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158589#discussion_r801561144
X-GitHub-Login: dalpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -63,6 +63,12 @@ self: super: {
>    # works fine there.
>    fakedata = dontCheck super.fakedata;
>  
> +  # The latest release on hackage has an upper bound on containers which
> +  # breaks the build, though it works with the version of containers present
> +  # and the upper bound doesn't exist in code anymore:
> +  # > https://github.com/roelvandijk/numerals
> +  numerals = doJailbreak (dontCheck super.numerals);

That was from before so I didn't touch it, not sure if it'd build fine without it now but can try in a few.

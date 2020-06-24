From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Haskell: configuration-common: updates to overrides
Date: Wed, 24 Jun 2020 02:45:03 +0000
Message-ID: <91312.rc444613815@nixpkgs.nixlore.dev>
In-Reply-To: <91312.rc443902676@nixpkgs.nixlore.dev>
References: <91312@nixpkgs.nixlore.dev> <91312.rc443902676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91312#discussion_r444613815
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1120,8 +1116,8 @@ self: super: {
>    # });
>    libnix = dontCheck super.libnix;
>  
> -  # Jailbreak: https://github.com/jaor/xmobar/issues/463
> -  # The test suite tries to mess with ALSA, which doesn't work in the build sandbox.
> +  # > 0.33 => rm 464.patch

Ah, so this is what the Hackage revision system was made for.

Above, I asked for you to ask the maintainers to upload a new release, but in a lot of these cases, just a new revision of an existing release would be sufficient.  I would expect package maintainers to know this and be able to make the call as to whether to do a new release or just bump deps in a revision.

As to whether or not we should be reporting upstream, I feel strongly that we should.  Nixpkgs is often the very first place that versioning problems with various packages are found, since we automatically compile and distribute many packages from Hackage.  I think it is important that we give back to the Haskell community by reporting versioning constraints that are too tight, so they can be fixed quickly.

Although I agree that this could be automated better.  We would definitely welcome any tools to automate any part of the process of working with the Haskell stuff in nixpkgs!

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 09:27:50 +0000
Message-ID: <164646.rc833038263@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc832267714@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc832267714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r833038263
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -164,6 +166,20 @@ buildStdenv.mkDerivation ({
>  
>    inherit src unpackPhase meta;
>  
> +  # add profiling and a second configure phase if we build with pgo

> For a regular firefox build you can just set `pgoSupport = false`, the change is quite clean in that regard.

What I mean is that we'd be building unoptimised firefox twice. Once for "reproducible" firefox and once for firefox-pgo.

Wouldn't it be better if we just took the regular firefox, generated profdata with it and then fed that profdata to the firefox drv again to build firefox-pgo?  
That way we cache the unoptimised build and it makes it a lot easier to inject your own profdata without rebuilding Firefox twice. This seems a lot cleaner to me architecturally.

> Yes, needless complexity as everything is hidden behind the `pgoSupport` flag.

That wouldn't change. The profiling would just happen in a separate drv rather than a phase. Same code, different place.

> You're saying we should stick with a slower browser for reproducibility.'s sake

No, I'm saying it should be there as an option. It'd be the one included in the graphical ISOs for example because the ISO's usage of Firefox is not performance critical while its integrity is critical. Users could obviously opt to use the optimised Firefox in their systems if they value performance above r13y. (I'd do that.)

> Why does firefox-bin´get a free pass?

It doesn't. From a r13y standpoint, binary packages are about as bad as it gets. They're 100% deterministic but completely fail on the transparency front.

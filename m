From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 12 Dec 2023 01:12:04 +0000
Message-ID: <225513.rc1423293313@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1422555745@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1422555745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1423293313
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -0,0 +1,193 @@
> [...]
> +  # a dummy Git repository, as Julia expects. Format the results as a YAML map from
> +  # dependency UUID -> Nix store location:
> +  # {
> +  #   "77ba4419-2d1f-58cd-9bb1-8ffee604a2e3":"/nix/store/...-NaNMath.jl-0877504",
> +  #   ...
> +  # }
> +  # This is also the point where we apply the packageOverrides.
> +  dependencyUuidToInfo = import dependencies { inherit fetchgit; };

Such a nix file would be massive and would noticeably increase the size of a Nixpkgs checkout. Julia's package set is comparable in size to Haskell's Hackage, which already requires special tricks to prune down and is still responsible for one of the largest files in this repo. There's some discussion of this above; I personally don't think it's a sustainable way to keep adding package sets to Nixpkgs. (See also the original PR description which lays out the process and rationale.)

This whole design depends on these couple uses of IFD. They will not run in Hydra, and the hope here is that this falls within the zone of being acceptable in Nixpkgs. (As with, for example, the `callCabal2nix` function.)

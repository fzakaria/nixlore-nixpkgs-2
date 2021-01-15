From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 06:38:44 +0000
Message-ID: <108562.rc557903838@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc553388400@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc553388400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r557903838
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://octave.sourceforge.io/${pname}/index.html";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ KarlJoad ];
> +    description = "Adds symbolic calculation features to GNU Octave";
> +  };
> +}).overrideAttrs (oldAttrs: rec {

@FRidh I have introduced the `requiredOctavePackages` attribute and associated functions to ensure that octave packages have all their other octave package dependencies tracked separately from others.

I am deliberately leaving the "`propagatedBuildInputs` hack" in the code, because it is needed so that packages (like the python environment for `symbolic`) are properly referenced in wrappers for octave. I wanted to handle these separately because both of these are run-time dependencies, but octave package dependencies should actually be installed into Octave, like a package the user specifies. However, other runtime dependencies should not (and cannot, particularly now) be installed into octave.

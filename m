From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 08 Jan 2021 05:33:53 +0000
Message-ID: <108562.rc553750766@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc553388400@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc553388400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553750766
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

Something that I thought of while I was working on the octave's arduino package was that `propagatedBuildInputs` doesn't actually get used in any meaningful way. See [here](https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-756554745) for a further discussion of the solution I would *like* to use.

If I can get `wrap.sh` to work correctly and add `propagatedBuildInputs` to the `PATH`, then I can completely remove the override. Because, if I have `propagatedBuildInputs = [ pythonEnv ];`, then the python interpreter for that environment will be added to `PATH`, and that interpreter has all the correct wrapping needed to find its declared libraries. This removes the need for me to mess around with the tarball at all.

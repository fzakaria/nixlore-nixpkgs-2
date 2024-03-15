From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 15 Mar 2024 01:26:46 +0000
Message-ID: <178717.rc1525654549@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1518978226@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1518978226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1525654549
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -815,6 +815,36 @@ rec {
> [...]
> +        # Use string interpolation instead of `toString`
> +        # to interpolate path values and path-like expressions.
> +        (lib.unique (builtins.sort builtins.lessThan (map (p: "${p}") paths)))
> +      ) + "\n");
> +    in
> +    # Get the referenecs of pathListFile, but
> +    # remove the line containing the path to pathListFile
> +    (writeReferencesToFile pathListFile).overrideAttrs (previousAttrs: {

> > Nothing is produced when passing __structuredAttrs = true;
> 
> Check `$NIX_ATTRS_JSON_FILE`/`.attrs.json`.
> 
> > with exportReferencesGraph = [ "graph" pkgs.hello ]
> 
> Looking at `closure-info.nix`, I guess this should be `exportReferencesGraph.graph = [ pkgs.hello ]` when using structured attrs

It's totally undocumented! Thanks for pointing out.

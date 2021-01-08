From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 08 Jan 2021 05:32:42 +0000
Message-ID: <108562.rc553750450@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc553388400@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc553388400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553750450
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

I needed the override because `symbolic` depends on being able to call `python3` from the environment (defined in `private/defaultpython.m`). Right now, I am using `substituteInPlace` to replace that reference. To do that:
1. I need to unpack the tarball (`dontUnpack = false`)
2. Perform the substitution (`buildPhase`)
3. Rebuild the tarball (`installPhase`)

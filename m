From: "colinxs" <colinxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extend writeShellScript and friends
Date: Sat, 29 May 2021 02:52:14 +0000
Message-ID: <123608.rc641879349@nixpkgs.nixlore.dev>
In-Reply-To: <123608.rc637453246@nixpkgs.nixlore.dev>
References: <123608@nixpkgs.nixlore.dev> <123608.rc637453246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123608#discussion_r641879349
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -1,5 +1,31 @@
> [...]
> +  bash = { 
> +    preamble = "#!${lib.getBin bash}/bin/bash"; 
> +    checkPhase = ''
> +      ${lib.getBin bash}/bin/bash -n $out
> +    '';
> +  };
> +  zsh = { 
> +    preamble = "#!${lib.getBin zsh}/bin/zsh";

I like it! It definitely makes more sense once you start thinking of `writePythonScript`, `writeJuliaScript`, etc.

I've seen more chatter lately of cleaning up nixpkgs in general (e.g. https://github.com/NixOS/nixpkgs/issues/107539), so maybe this could part of that discussion?

I'd love if there was a standardized interface for where these kinds of functions should live. I kind of like the idea of there being a canonical `langPlatform` (e.g. `rustPlatform`) for every language where all things related to `lang` could live.

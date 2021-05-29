From: "colinxs" <colinxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extend writeShellScript and friends
Date: Sat, 29 May 2021 02:44:47 +0000
Message-ID: <123608.rc641878650@nixpkgs.nixlore.dev>
In-Reply-To: <123608.rc637451650@nixpkgs.nixlore.dev>
References: <123608@nixpkgs.nixlore.dev> <123608.rc637451650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123608#discussion_r641878650
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -1,5 +1,31 @@
> [...]
> +let
> +  runtime = { 
> +    preamble = "#!${runtimeShell}";
> +    checkPhase = ''
> +      ${stdenv.shell} -n $out
> +    '';
> +  };
> +  bash = {

It's a bit superfluous, but I liked the distinction between the nixpkgs-wide runtime shell, whatever that may be, and bash. That way if I choose bash, I know it's bash, rather than assuming `runtimeShell == bash`. I know there was talk awhile ago of switching runtimeShell to dash for performance.

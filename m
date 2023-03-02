From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNginxConfig: use crossplane to test the output
Date: Thu, 02 Mar 2023 23:40:25 +0000
Message-ID: <219247.rc1123869853@nixpkgs.nixlore.dev>
In-Reply-To: <219247.rc1123826694@nixpkgs.nixlore.dev>
References: <219247@nixpkgs.nixlore.dev> <219247.rc1123826694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219247#discussion_r1123869853
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -225,11 +225,12 @@ let
> [...]
>      passAsFile = [ "text" ];
> -    nativeBuildInputs = [ gixy ];
> +    nativeBuildInputs = [ gixy nginx ];
>    } /* sh */ ''
>      # nginx-config-formatter has an error - https://github.com/1connect/nginx-config-formatter/issues/16
>      awk -f ${awkFormatNginx} "$textPath" | sed '/^\s*$/d' > $out
>      gixy $out
> +    nginx -c $out -e /dev/null -t

Yeah I think the best we're going to get is `crossplane parse --single-file $out | jq '.status != "ok" and (.errors | map(.error) | join("\n") + "\n" | halt_error) // empty'` (apologies for probably inefficient `jq` expression, I am no `jq` expert)

It doesn't catch the `server_name *;` example from the Discord, but that does catch more than gixy does (like bad syntax), so maybe that's worth it

There is a `--strict` option for crossplane but I worry if people have custom modules it might get upset about that in strict mode so probably best to leave it out or make it opt-in for the writer

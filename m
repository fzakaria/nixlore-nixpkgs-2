From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: init at 1.0
Date: Thu, 13 Jan 2022 08:28:08 +0000
Message-ID: <154785.rc783730985@nixpkgs.nixlore.dev>
In-Reply-To: <154785.rc783367884@nixpkgs.nixlore.dev>
References: <154785@nixpkgs.nixlore.dev> <154785.rc783367884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154785#discussion_r783730985
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-drawio-filter/default.nix b/pkgs/tools/misc/pandoc-drawio-filter/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = tag;
> +    sha256 = "sha256-sVjE8fCV7XLrnSVYu1RYU+QflcCNrhLPulE0AQQQWt4=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    drawio
> +    pandocfilters
> +    xvfb-run

xvfb is not a build tool in this context. the python script runs drawio through xvfb because drawio does not properly work without an x server.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: init at 1.0
Date: Wed, 12 Jan 2022 19:11:49 +0000
Message-ID: <154785.rc783367884@nixpkgs.nixlore.dev>
In-Reply-To: <154785.patch.768523dd4327@nixpkgs.nixlore.dev>
References: <154785@nixpkgs.nixlore.dev> <154785.patch.768523dd4327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154785#discussion_r783367884
X-GitHub-Login: roberth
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

I don't think `xvfb-run` needs to be here, but I may be wrong.

To my understanding, `buildInputs` is not for build _tools_ that need to run during the build. We should use `nativeBuildInputs` for that purpose.

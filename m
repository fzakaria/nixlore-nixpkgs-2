From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sat, 31 Oct 2020 20:22:48 +0000
Message-ID: <102225.rc515535532@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#discussion_r515535532
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsrht/default.nix b/pkgs/build-support/fetchsrht/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +, name ? "source"
> +, ... # For hash agility
> +} @ args:
> +
> +with lib;
> +
> +if !(elem vc [ "git" "hg" ])
> +  then throw "fetchFromSourcehut: Version control ${vc} is not supported"

IDK if there is a better way to do it

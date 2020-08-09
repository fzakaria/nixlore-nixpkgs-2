From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: init at 3.9.1
Date: Sun, 09 Aug 2020 23:12:12 +0000
Message-ID: <94828.rc467640292@nixpkgs.nixlore.dev>
In-Reply-To: <94828.rc467619677@nixpkgs.nixlore.dev>
References: <94828@nixpkgs.nixlore.dev> <94828.rc467619677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94828#discussion_r467640292
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit sha256;
> +
> +    owner = "dopplerhq";
> +    repo = "cli";
> +    rev = version;
> +  };

see https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/4

Essentially `let ... in` is a small `rec` attr set `let a=b; b=a; in ..`, I find them largely interchangeable.

The benefits are marginal, and I find using `rec` improve readability dramatically. It also groups the attrs in their respective callsite, instead of having a flat listing of let bindings.

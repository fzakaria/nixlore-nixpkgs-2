From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 06 Jan 2021 21:39:12 +0000
Message-ID: <108562.rc552973954@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc552658038@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc552658038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r552973954
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,92 @@
> [...]
> +            version = pkgs.python2Packages.sympy.version;
> +            src = pkgs.python2Packages.sympy.src;
> +          });
> +        };
> +      in python3.override {inherit packageOverrides; self = overridenPython; };
> +    in overridenPython.withPackages (ps: [
> +      ps.sympy
> +      ps.mpmath

Sorry. Doing that rebase, and just figured out what you meant by `octave.passthru.python`. Working on it.

However, I'm not sure what you mean by "compose this inside the expression". Can you explain further?

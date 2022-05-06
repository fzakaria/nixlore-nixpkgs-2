From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Fri, 06 May 2022 15:30:20 +0000
Message-ID: <164328.rc866942100@nixpkgs.nixlore.dev>
In-Reply-To: <164328.rc859944472@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev> <164328.rc859944472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#discussion_r866942100
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-tablenos/default.nix b/pkgs/tools/misc/pandoc-tablenos/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-FwzsRziY3PoySo9hIFuLw6tOO9oQij6oQEyoY8HgnII=";
> +  };
> +
> +  propagatedBuildInputs = [ pandoc-xnos ];
> +
> +  # Different pandoc executables are not available
> +  doCheck = false;

If I understand correctly these are simply stubs calling `xnos`, so the reason to keep them separate upstream (pip) would merely be to select fine-grained capability, even though from a resource-usage perspective it hardly makes a difference.
But I guess it's cleanest to just mirror the package units/scope from upstream.

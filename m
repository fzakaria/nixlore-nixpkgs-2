From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastnlo_toolkit: 2.3.1pre-2411 -> 2.5.0pre-2823
Date: Sun, 08 Aug 2021 19:15:46 +0000
Message-ID: <131970.rc684817201@nixpkgs.nixlore.dev>
In-Reply-To: <131970.rc681024434@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev> <131970.rc681024434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970#discussion_r684817201
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -15,17 +16,23 @@
> [...]
> -  };
> +  src = fetchFromGitLab {
> +    domain = "gitlab.etp.kit.edu";
> +    owner = "qcd-public";
> +    repo = "fastNLO";
> +    inherit rev;
> +    hash = "sha256-FEKnEnK90tT4BJJ6MLva9lCl3aYzO1YGdx/8Ol2vM7M=";
> +  } + /v2.5/toolkit;

> Then why do we replace pname in URLs all over the place?

Because some people were insisting on this a lot, so we ended up replacing with `${pname}` where possible, that was before automatic updates for `version` were a thing. I agree, it was pointless. In the rare case when project changes its name we can afford to spend time to edit the name in few places.

> You can't easily visit the URL and need to think extra hard if it is still correct.

So `${pname}` melts our brains, and the `/v${lib.versions.majorMinor version}/toolkit` melts them twice as hard :)

> Version numbers can be automatically updated and are the only thing that should be substituted everywhere.

The automatic updates are neat as a technology, but in practice I don't get much benefit from this as a maintainer. Not enough to entice me to go so far at replacing version strings. We have different priorities here.

From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 17 Dec 2020 16:40:10 +0000
Message-ID: <105877.rc545233907@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc541569657@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc541569657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r545233907
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +      }
> +      { case = isPrefixGforgeDomain; out = fetchurl {
> +            url = "https://${domain}/releases/${repo}-${rev}.tar.gz";
> +            inherit sha256;
> +          };
> +      }
> +    ] null;
> +    # coq-clean-src = src: {

Given the outcome of the discussion, I think I will not do source filtering yet, maybe in a subsequent PR.

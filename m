From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Sat, 12 Dec 2020 13:21:20 +0000
Message-ID: <105877.rc541575083@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc541569657@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc541569657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r541575083
X-GitHub-Login: vbgl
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

Sounds like a useful feature during the development. For packaging, it does not make much sense, does it? So I would say opt-in.

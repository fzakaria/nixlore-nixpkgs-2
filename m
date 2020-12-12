From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Sat, 12 Dec 2020 13:42:59 +0000
Message-ID: <105877.rc541578900@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc541569657@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc541569657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r541578900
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

indeed, but if one relies on coqPackages to get a "standard" version of a package for a development branch, they would get an unfiltered package, which means their local copy would part from the `package.override {version = "branch"; }`, which is something I tried very hard to enforce (it will prevent repetitions of builds across different CIs), of course, I could always add an extra argument to override (e.g. `filterSource = true;`), but I'm not sure what we have to gain with the opt-in...

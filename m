From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Sat, 12 Dec 2020 13:03:17 +0000
Message-ID: <105877.rc541572390@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc541569657@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc541569657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r541572390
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

Well spotted, I am still hesitant whether to include an opt in or opt out (can't decide yet) source filtering of files that are known not to be part of coq build process, to stop recompiling everything just because a readme or changelog changed... do you have an opinion?
(the comment was a copy-past-of-old-code / reminder for me to deal with this)

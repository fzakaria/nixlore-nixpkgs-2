From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Sat, 12 Jun 2021 23:03:22 +0000
Message-ID: <126674.rc650445198@nixpkgs.nixlore.dev>
In-Reply-To: <126674.rc650436461@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.rc650436461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r650445198
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,397 @@
> [...]
> +environment including prebuilt Haskell libraries. However, in this
> +area sacrifices have been made due to self-imposed restrictions in
> +nixpkgs, to lessen the maintenance effort and improve performance.
> +Therefore it may be advantageous to use an alternative to the
> +Haskell infrastructure in nixpkgs for development environments in
> +many cases. The main limitations are that we only provide first-class
> +support for the default compiler (currently GHC 8.10.4) and usually
> +only provide a default and (if different) the latest version of

Yeah, I want to explain this in more detail in the section “Package Set Generation”. Basically we use the latest version of every package from hackage by default unless it is part of stackage or there has been a pin manually set up. In those cases we use the manual version constraint or the one from stackage to get the version of the standard attribute and additionally generate an attribute `package-name_A_B_C_D` which points to the latest version from hackage.

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: init at 1.0
Date: Thu, 13 Jan 2022 09:03:24 +0000
Message-ID: <154785.rc783757388@nixpkgs.nixlore.dev>
In-Reply-To: <154785.rc783326056@nixpkgs.nixlore.dev>
References: <154785@nixpkgs.nixlore.dev> <154785.rc783326056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154785#discussion_r783757388
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-drawio-filter/default.nix b/pkgs/tools/misc/pandoc-drawio-filter/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonApplication {
> +  name = "pandoc-drawio-filter";
> +  version = tag;
> +
> +  src = fetchFromGitHub {
> +    owner = "tfc";
> +    repo = "pandoc-drawio-filter";
> +    rev = tag;

> What do you mean?

That's the effect of your change. You've added a keyword that has the effect of bringing those identifiers into scope for subexpressions that don't need it.

I guess it "works", but it doesn't convey intent the way a `let` binding does.

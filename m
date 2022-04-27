From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add toShellVars
Date: Wed, 27 Apr 2022 12:11:26 +0000
Message-ID: <170583.rc859716219@nixpkgs.nixlore.dev>
In-Reply-To: <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev> <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583#discussion_r859716219
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -324,6 +325,53 @@ rec {
> [...]
> +
> +     This function expects an attribute set of key-value pairs to be translated
> +     into shell variables. If the values are strings (or string-coercible), then
> +     the generated code is POSIX sh-compatible.
> +
> +     Values can also be lists of strings or attribute sets of strings, which are
> +     translated into Bash-style arrays and associative arrays respectively.
> +     Make sure that the shell for which you're writing supports this syntax.

These paragraphs switch between aspects multiple times.

Outline suggestion

`toShellVars`: short description referencing `toShellVar`. No need to go into detail.

`toShellVar`:

First paragraph: purpose of function.

Second paragraph: describe how values are mapped to variable assignments.

Third paragraph: POSIX sh compatibility.

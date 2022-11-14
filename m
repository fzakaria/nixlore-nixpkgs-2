From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Mon, 14 Nov 2022 16:21:51 +0000
Message-ID: <199363.rc1021775733@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1021637493@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1021637493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1021775733
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -278,40 +278,54 @@ rec {
> [...]
>      /* If this option is true, the output is indented with newlines for attribute sets and lists */
> -    multiline ? true
> +    multiline ? true,
> +    /* Render paths with these prefixes using angle bracket syntax, e.g.
> +         toPretty { searchPath = [ { name = "foo"; prefix = "/path/to/foo"; } ]; } /path/to/foo/bar/qux
> +         ==> "<foo/bar/qux>"
> +       Type: [ { name = string; prefix = string or path; } ] */
> +    searchPath ? []

the issue is mostly that the generated paths look like nix could process them, given correct flags. arguably stripping paths entirely instead of replacing them with some name/placeholder is somewhat misleading (which is the most relevant thing for the `extraModuleSources` case). if we can make paths without names or with duplicated names obviously not-directly-parseable that's also fine, maybe even render the search path into option docs somewhere?

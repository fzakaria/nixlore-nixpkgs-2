From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Thu, 02 Mar 2023 22:52:25 +0000
Message-ID: <219235.rc1123821512@nixpkgs.nixlore.dev>
In-Reply-To: <219235.rc1123800668@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.rc1123800668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1123821512
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -355,6 +355,21 @@ rec {
> [...]
> +  /* Escape the string so it can be safely placed inside a URL
> +     query.
> +
> +     Type: escapeQuery = string -> string
> +
> +     Example:
> +       escapeQuery "foo bar"
> +       => "foo%20bar"

`escapeURLWithAllowedCharsButShorterName`, and define `escapeURL = escapeURLWithAllowedCharsButShorterName []`. I think it's good to have "`escapeURL`" do the obvious scheme-agnostic thing anyway.

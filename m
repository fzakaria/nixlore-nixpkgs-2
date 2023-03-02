From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Thu, 02 Mar 2023 22:26:49 +0000
Message-ID: <219235.rc1123800668@nixpkgs.nixlore.dev>
In-Reply-To: <219235.patch.7089294f1006@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.patch.7089294f1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1123800668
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

```suggestion
       => "foo%20bar"
       
       escapeQuery "foo/bar"
       => "foo%2Fbar"
```

Make it clear that we are escaping reserved characters, as for some use cases it might make sense to leave them be. If this turns out to be needed in the future we can always make the set of allowed characters a parameter.

Also add this to the tests.

(Feel free to combine the two examples into one)

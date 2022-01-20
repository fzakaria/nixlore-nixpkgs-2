From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Thu, 20 Jan 2022 21:40:43 +0000
Message-ID: <155522.rc789171332@nixpkgs.nixlore.dev>
In-Reply-To: <155522.rc789140961@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev> <155522.rc789140961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#discussion_r789171332
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -300,6 +300,19 @@ rec {
> [...]
> +    # Allow a newline character at the end and trim it in the merge function.
> +    singleLineStr =
> +      let
> +        inherit (strMatching "[^\n\r]*\n?") check merge;
> +      in
> +      mkOptionType {
> +        name = "singleLineStr";
> +        description = "string that doesn't contain [\\n\\r]";

I wondered about matching both but I saw that everywhere in nixpkgs there were splits and concats with just `\n` and very few occurrences of `\r` so I thought not allowing `\r` inside the string is relatively harmless (and there's a few occurrences of that in nixpkgs) but actually expecting a `\r\n` at the end would be a first.
